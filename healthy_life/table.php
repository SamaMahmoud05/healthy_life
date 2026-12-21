<?php
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/layout.php';
require_login();
$t = (string)($_GET['t'] ?? '');
$T = get_table($t);
$cols = array_keys($T['cols']);
// Show the key first, then the most useful columns
$first = array_values(array_intersect(array_merge($T['pk'], ['name', 'full_name', 'meal_name', 'ingredient_name', 'age', 'phone', 'allergy_notes']), $cols));
$cols = array_values(array_unique(array_merge($first, $cols)));

$q = trim((string)($_GET['q'] ?? ''));
$sort = (string)($_GET['sort'] ?? ($T['pk'][0] ?? $cols[0]));
if (!isset($T['cols'][$sort])) { $sort = $cols[0]; }
$dir = (strtolower((string)($_GET['dir'] ?? 'asc')) === 'desc') ? 'DESC' : 'ASC';
$page = max(1, (int)($_GET['p'] ?? 1));

$where = ''; $params = [];
if ($q !== '') {
    $like = [];
    foreach ($cols as $c) { $like[] = 'CAST(' . qi($c) . ' AS CHAR) LIKE ?'; $params[] = '%' . $q . '%'; }
    $where = 'WHERE ' . implode(' OR ', $like);
}
if (isset($_GET['export'])) {
    $ec = array_values(array_filter($cols, function ($x) { return $x !== 'password_hash'; }));
    $es = db()->prepare('SELECT ' . implode(', ', array_map('qi', $ec)) . ' FROM ' . qi($t) . ' ' . $where . ' ORDER BY ' . qi($sort) . ' ' . $dir);
    $es->execute($params);
    header('Content-Type: text/csv; charset=utf-8');
    header('Content-Disposition: attachment; filename="' . $t . '.csv"');
    echo "\xEF\xBB\xBF";
    $out = fopen('php://output', 'w');
    fputcsv($out, array_map(function ($x) use ($t) { return $x === $t . '_id' ? 'ID' : ucfirst(str_replace('_', ' ', preg_replace('/_id$/', '', $x))); }, $ec));
    foreach ($es->fetchAll(PDO::FETCH_NUM) as $row) { fputcsv($out, $row); }
    exit;
}
$st = db()->prepare('SELECT COUNT(*) FROM ' . qi($t) . ' ' . $where);
$st->execute($params);
$total = (int)$st->fetchColumn();
$pages = max(1, (int)ceil($total / PAGE_SIZE));
if ($page > $pages) { $page = $pages; }
$offset = ($page - 1) * PAGE_SIZE;
$st = db()->prepare('SELECT * FROM ' . qi($t) . ' ' . $where . ' ORDER BY ' . qi($sort) . ' ' . $dir . ' LIMIT ' . (int)PAGE_SIZE . ' OFFSET ' . (int)$offset);
$st->execute($params);
$rows = $st->fetchAll();

// readable labels for foreign-key values shown in this page
$fkLabels = [];
foreach ($T['fk'] as $c => $fk) {
    $vals = [];
    foreach ($rows as $r) { if ($r[$c] !== null) { $vals[(string)$r[$c]] = 1; } }
    if (!$vals) { continue; }
    $vals = array_keys($vals);
    $lc = label_col($fk['table']) ?: $fk['col'];
    $in = implode(',', array_fill(0, count($vals), '?'));
    $s2 = db()->prepare('SELECT ' . qi($fk['col']) . ' AS v, ' . qi($lc) . ' AS l FROM ' . qi($fk['table']) . ' WHERE ' . qi($fk['col']) . ' IN (' . $in . ')');
    $s2->execute($vals);
    foreach ($s2->fetchAll() as $x) { $fkLabels[$c][(string)$x['v']] = $x['l']; }
}
// Friendly column titles
function nice_col(string $c): string {
    if ($c === 'password_hash') { return 'Password'; }
    $x = preg_replace('/_id$/', '', $c);
    return ucfirst(str_replace('_', ' ', $x));
}
// Doctors, coaches and planners are shown by their staff name
function staff_names(): array {
    static $n = null;
    if ($n === null) {
        $n = [];
        foreach (db()->query('SELECT staff_id, name FROM staff')->fetchAll() as $r) { $n[(string)$r['staff_id']] = $r['name']; }
    }
    return $n;
}
foreach ($T['fk'] as $c => $fk) {
    if ($fk['col'] === 'staff_id' && $fk['table'] !== 'staff') { $fkLabels[$c] = staff_names(); }
}
function sort_link(string $t, string $c, string $sort, string $dir, string $q): string {
    $nd = ($sort === $c && $dir === 'ASC') ? 'desc' : 'asc';
    $arrow = $sort === $c ? ($dir === 'ASC' ? ' ▲' : ' ▼') : '';
    return '<a href="table.php?' . h(http_build_query(['t' => $t, 'q' => $q, 'sort' => $c, 'dir' => $nd])) . '">' . h($c === $t . '_id' ? 'ID' : nice_col($c)) . $arrow . '</a>';
}
page_header(pretty($t), $t);
?>
<div class="bar"><h1><?= h(pretty($t)) ?> <small>(<?= $total ?>)</small></h1>
<span class="spacer"></span>
<a class="btn light noprint" href="table.php?<?= h(http_build_query(['t' => $t, 'q' => $q, 'sort' => $sort, 'dir' => strtolower($dir), 'export' => 1])) ?>">Export CSV</a>
<button type="button" class="btn light noprint" onclick="window.print()">Print</button>
<a class="btn noprint" href="form.php?t=<?= urlencode($t) ?>">+ Add new</a></div>
<form class="search" method="get"><input type="hidden" name="t" value="<?= h($t) ?>">
<input name="q" value="<?= h($q) ?>" placeholder="Search in <?= h(pretty($t)) ?>…"><button class="btn light">Search</button>
<?php if ($q !== ''): ?><a href="table.php?t=<?= urlencode($t) ?>">Clear</a><?php endif; ?></form>
<div class="tablewrap"><table class="data"><thead><tr>
<?php foreach ($cols as $c): ?><th><?= sort_link($t, $c, $sort, $dir, $q) ?></th><?php endforeach; ?>
<th>Actions</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="<?= count($cols) + 1 ?>" class="muted">No records.</td></tr><?php endif; ?>
<?php foreach ($rows as $r):
    $pk = []; foreach ($T['pk'] as $c) { $pk[$c] = $r[$c]; }
    $editQ = http_build_query(['t' => $t, 'pk' => $pk]); ?>
<tr>
<?php foreach ($cols as $c): $v = $r[$c]; $m = $T['cols'][$c]; ?>
  <td><?php
    if ($v === null) { echo '<span class="null">—</span>'; }
    elseif ($c === 'password_hash') { echo '<span class="null">••••••</span>'; }
    elseif (isset($T['fk'][$c])) {
        $fk = $T['fk'][$c]; $lab = $fkLabels[$c][(string)$v] ?? '';
        echo '<a href="form.php?' . h(http_build_query(['t' => $fk['table'], 'pk' => [$fk['col'] => $v]])) . '">' . h($lab !== '' ? $lab : $v) . '</a>';
    }
    elseif ($m['coltype'] === 'tinyint(1)') { echo $v ? 'Yes' : 'No'; }
    else { $s = (string)$v; echo h(mb_strlen($s) > 60 ? mb_substr($s, 0, 60) . '…' : $s); }
  ?></td>
<?php endforeach; ?>
  <td class="act"><?php if ($T['pk']): ?>
    <?php if ($t === 'client'): ?><a href="client.php?id=<?= (int)$r['client_id'] ?>">Open</a><?php endif; ?>
    <a href="form.php?<?= h($editQ) ?>">Edit</a>
    <form method="post" action="delete.php" class="js-confirm" data-msg="Delete this record? This cannot be undone.">
      <input type="hidden" name="csrf" value="<?= h(csrf_token()) ?>"><input type="hidden" name="t" value="<?= h($t) ?>">
      <?php foreach ($pk as $c => $v): ?><input type="hidden" name="pk[<?= h($c) ?>]" value="<?= h($v) ?>"><?php endforeach; ?>
      <button class="link danger">Delete</button></form>
  <?php else: ?>—<?php endif; ?></td>
</tr>
<?php endforeach; ?>
</tbody></table></div>
<div class="pager">Page <?= $page ?> of <?= $pages ?>
<?php if ($page > 1): ?><a href="table.php?<?= h(http_build_query(['t' => $t, 'q' => $q, 'sort' => $sort, 'dir' => strtolower($dir), 'p' => $page - 1])) ?>">‹ Prev</a><?php endif; ?>
<?php if ($page < $pages): ?><a href="table.php?<?= h(http_build_query(['t' => $t, 'q' => $q, 'sort' => $sort, 'dir' => strtolower($dir), 'p' => $page + 1])) ?>">Next ›</a><?php endif; ?></div>
<?php page_footer();
