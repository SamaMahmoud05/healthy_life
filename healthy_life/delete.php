<?php
require_once __DIR__ . '/includes/functions.php';
require_login();
if ($_SERVER['REQUEST_METHOD'] !== 'POST') { header('Location: index.php'); exit; }
csrf_check();
$t = (string)($_POST['t'] ?? '');
$T = get_table($t);
$pk = pk_from($T, $_POST);
if ($pk === null) { flash('Missing key – nothing deleted.', 'err'); header('Location: table.php?t=' . urlencode($t)); exit; }
try {
    $p = []; $w = pk_where($pk, $p);
    $st = db()->prepare('DELETE FROM ' . qi($t) . ' WHERE ' . $w . ' LIMIT 1');
    $st->execute($p);
    flash('Record deleted.');
} catch (PDOException $e) {
    flash(friendly_error($e), 'err');
}
header('Location: table.php?t=' . urlencode($t));
