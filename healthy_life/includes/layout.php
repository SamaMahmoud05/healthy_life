<?php
function page_header(string $title, ?string $active = null): void {
    $S = schema();
    $listed = [];
    foreach (MODULES as $tables) { foreach ($tables as $t) { $listed[$t] = true; } }
    $other = array_values(array_filter(array_keys($S), function ($t) use ($listed) { return !isset($listed[$t]); }));
    ?><!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= h($title) ?> – <?= h(SITE_NAME) ?></title>
<link rel="stylesheet" href="assets/style.css?v=8"></head><body>
<?php
$home = basename($_SERVER['SCRIPT_NAME']) === 'index.php' && !isset($_GET['m']);
$current = $_GET['m'] ?? '';
foreach (MODULES as $mod => $tables) { if (in_array($active, $tables, true)) { $current = $mod; } }
?>
<div class="layout"><nav class="side">
  <a class="brand" href="index.php"><?= h(SITE_NAME) ?></a>
  <a class="<?= $home ? 'active' : '' ?>" href="index.php">Home</a>
  <?php foreach (MODULES as $mod => $tables): ?>
    <a class="<?= $current === $mod ? 'active' : '' ?>" href="index.php?m=<?= urlencode($mod) ?>"><?= h($mod) ?></a>
  <?php endforeach; ?>
  <?php if ($other): ?><a class="<?= $current === 'Other' ? 'active' : '' ?>" href="index.php?m=Other">Other</a><?php endif; ?>
  <a class="logout" href="logout.php">Log out</a>
</nav><main>
  <form class="searchbar" action="search.php" method="get">
    <input type="search" name="q" placeholder="Search the whole clinic..." required value="<?= h((string)($_GET['q'] ?? '')) ?>">
    <button type="submit">Search</button>
  </form>
<?php if (!empty($_SESSION['flash'])): [$ft, $fm] = $_SESSION['flash']; unset($_SESSION['flash']); ?>
  <div class="flash <?= h($ft) ?>"><?= h($fm) ?></div>
<?php endif;
}
function page_footer(): void { ?>
</main></div>
<div class="modal" id="confirmBox" hidden><div class="modalcard">
  <h3>Are you sure?</h3><p id="confirmMsg">This cannot be undone.</p>
  <div class="modalbtns"><button type="button" class="btn light" id="confirmNo">Cancel</button><button type="button" class="btn danger" id="confirmYes">Yes, delete</button></div>
</div></div>
<script>
(function () {
  var box = document.getElementById('confirmBox'), pending = null;
  document.querySelectorAll('form.js-confirm').forEach(function (f) {
    f.addEventListener('submit', function (e) {
      e.preventDefault(); pending = f;
      document.getElementById('confirmMsg').textContent = f.dataset.msg || 'This cannot be undone.';
      box.hidden = false; document.getElementById('confirmNo').focus();
    });
  });
  function close() { box.hidden = true; pending = null; }
  document.getElementById('confirmNo').onclick = close;
  box.onclick = function (e) { if (e.target === box) close(); };
  document.addEventListener('keydown', function (e) { if (e.key === 'Escape') close(); });
  document.getElementById('confirmYes').onclick = function () { var f = pending; box.hidden = true; if (f) { f.submit(); } };

  document.querySelectorAll('input[data-step]').forEach(function (i) {
    var s = parseFloat(i.dataset.step), w = document.createElement('div');
    w.className = 'stepper'; i.parentNode.insertBefore(w, i);
    function btn(t, d) {
      var b = document.createElement('button'); b.type = 'button'; b.textContent = t;
      b.onclick = function () { var v = parseFloat(i.value) || 0; i.value = Math.max(0, v + d); };
      return b;
    }
    w.appendChild(btn('\u2212', -s)); w.appendChild(i); w.appendChild(btn('+', s));
    i.addEventListener('keydown', function (e) {
      if (e.key === 'ArrowUp' || e.key === 'ArrowDown') { e.preventDefault(); i.value = Math.max(0, (parseFloat(i.value) || 0) + (e.key === 'ArrowUp' ? s : -s)); }
    });
  });
})();
</script>
</body></html>
<?php }
