<?php
require_once __DIR__ . '/../config.php';
if (session_status() === PHP_SESSION_NONE) { session_start(); }

function db(): PDO {
    static $pdo = null;
    if ($pdo === null) {
        $pdo = new PDO('mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4', DB_USER, DB_PASS, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]);
    }
    return $pdo;
}
function h($v): string { return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }
function qi(string $name): string { return '`' . str_replace('`', '``', $name) . '`'; }
function pretty(string $t): string { return TABLE_LABELS[$t] ?? ucfirst($t); }

function csrf_token(): string {
    if (empty($_SESSION['csrf'])) { $_SESSION['csrf'] = bin2hex(random_bytes(16)); }
    return $_SESSION['csrf'];
}
function csrf_check(): void {
    $t = $_POST['csrf'] ?? '';
    if (!hash_equals($_SESSION['csrf'] ?? '', (string)$t)) { http_response_code(400); exit('Invalid CSRF token. Go back and reload the page.'); }
}
function require_login(): void {
    if (empty($_SESSION['logged_in'])) { header('Location: login.php'); exit; }
}
function flash(string $msg, string $type = 'ok'): void { $_SESSION['flash'] = [$type, $msg]; }

/** Reads tables, columns, primary keys and single-column foreign keys from information_schema. */
function schema(): array {
    static $S = null;
    if ($S !== null) { return $S; }
    $pdo = db(); $S = [];
    $st = $pdo->prepare(
        "SELECT TABLE_NAME AS t, COLUMN_NAME AS c, DATA_TYPE AS dt, COLUMN_TYPE AS ct, IS_NULLABLE AS nl,
                COLUMN_KEY AS ck, EXTRA AS ex, COLUMN_DEFAULT AS df, CHARACTER_MAXIMUM_LENGTH AS ln
         FROM information_schema.COLUMNS
         WHERE TABLE_SCHEMA = ?
           AND TABLE_NAME IN (SELECT TABLE_NAME FROM information_schema.TABLES WHERE TABLE_SCHEMA = ? AND TABLE_TYPE = 'BASE TABLE')
         ORDER BY TABLE_NAME, ORDINAL_POSITION");
    $st->execute([DB_NAME, DB_NAME]);
    foreach ($st->fetchAll() as $r) {
        $t = $r['t'];
        if (!isset($S[$t])) { $S[$t] = ['cols' => [], 'pk' => [], 'fk' => []]; }
        $S[$t]['cols'][$r['c']] = [
            'type' => strtolower($r['dt']), 'coltype' => strtolower($r['ct']),
            'nullable' => ($r['nl'] === 'YES'), 'auto' => (stripos((string)$r['ex'], 'auto_increment') !== false),
            'default' => $r['df'], 'len' => $r['ln'],
        ];
        if ($r['ck'] === 'PRI') { $S[$t]['pk'][] = $r['c']; }
    }
    $st = $pdo->prepare(
        "SELECT TABLE_NAME AS t, COLUMN_NAME AS c, REFERENCED_TABLE_NAME AS rt, REFERENCED_COLUMN_NAME AS rc, CONSTRAINT_NAME AS cn
         FROM information_schema.KEY_COLUMN_USAGE
         WHERE TABLE_SCHEMA = ? AND REFERENCED_TABLE_NAME IS NOT NULL
         ORDER BY TABLE_NAME, CONSTRAINT_NAME, ORDINAL_POSITION");
    $st->execute([DB_NAME]);
    $groups = [];
    foreach ($st->fetchAll() as $r) { $groups[$r['t']][$r['cn']][] = $r; }
    foreach ($groups as $t => $cons) {
        foreach ($cons as $rows) {
            if (count($rows) === 1 && isset($S[$t])) {
                $S[$t]['fk'][$rows[0]['c']] = ['table' => $rows[0]['rt'], 'col' => $rows[0]['rc']];
            }
        }
    }
    return $S;
}
function get_table(string $t): array {
    $S = schema();
    if (!isset($S[$t])) { http_response_code(404); exit('Unknown table.'); }
    return $S[$t];
}
/** Column used as a readable label when a table is shown in a dropdown or as a foreign-key value. */
function label_col(string $t): ?string {
    $S = schema();
    if (!isset($S[$t])) { return null; }
    $cols = $S[$t]['cols']; $pk = $S[$t]['pk'];
    foreach (['name', 'full_name', 'title'] as $c) { if (isset($cols[$c])) { return $c; } }
    // a natural key (varchar primary key) is the readable name, e.g. allergy_name, restriction_name
    foreach ($pk as $c) { if (isset($cols[$c]) && in_array($cols[$c]['type'], ['varchar', 'char'], true)) { return $c; } }
    foreach ($cols as $c => $m) { if (strpos($c, 'name') !== false && !in_array($c, $pk, true)) { return $c; } }
    foreach ($cols as $c => $m) { if (in_array($m['type'], ['varchar', 'char'], true) && !in_array($c, $pk, true)) { return $c; } }
    return null;
}
function fk_options(string $rt, string $rc): array {
    $lc = label_col($rt) ?: $rc;
    $sql = 'SELECT ' . qi($rc) . ' AS v, ' . qi($lc) . ' AS l FROM ' . qi($rt) . ' ORDER BY l LIMIT 2000';
    return db()->query($sql)->fetchAll();
}
function pk_from(array $T, array $src): ?array {
    if (empty($src['pk']) || !is_array($src['pk']) || !$T['pk']) { return null; }
    $out = [];
    foreach ($T['pk'] as $c) {
        if (!isset($src['pk'][$c]) || is_array($src['pk'][$c])) { return null; }
        $out[$c] = (string)$src['pk'][$c];
    }
    return $out;
}
function pk_where(array $pk, array &$params): string {
    $parts = [];
    foreach ($pk as $c => $v) { $parts[] = qi($c) . ' = ?'; $params[] = $v; }
    return implode(' AND ', $parts);
}
function friendly_error(PDOException $e): string {
    $code = $e->errorInfo[1] ?? 0;
    if ($code == 1062) { return 'Duplicate value: a record with the same unique key already exists.'; }
    if ($code == 1452) { return 'Invalid reference: choose an existing related record in the dropdown.'; }
    if ($code == 1451) { return 'Cannot delete: other records still depend on this one. Delete or change them first.'; }
    if ($code == 1364 || $code == 1048) { return 'A required field is missing: ' . ($e->errorInfo[2] ?? ''); }
    return 'Database error: ' . ($e->errorInfo[2] ?? $e->getMessage());
}
function scalar(string $sql) {
    try { return db()->query($sql)->fetchColumn(); } catch (Throwable $e) { return null; }
}
