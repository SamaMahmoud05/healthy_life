<?php
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/layout.php';
require_login();
try { $S = schema(); } catch (Throwable $e) { exit('Cannot read the database: ' . h($e->getMessage())); }

$m = (string)($_GET['m'] ?? '');
$groups = MODULES;
$listed = $groups ? array_merge(...array_values($groups)) : [];
$groups['Other'] = array_values(array_diff(array_keys($S), $listed));

$shown = isset($groups[$m]) ? [$m => $groups[$m]] : $groups;
page_header(isset($groups[$m]) ? $m : 'Home');
?>
<h1><?= h(isset($groups[$m]) ? $m : 'Choose what to work on') ?></h1>
<div class="panels">
<?php foreach ($shown as $group => $tables): if (!$tables) { continue; } ?>
  <section class="panel">
    <h2><?= h($group) ?></h2>
    <?php foreach ($tables as $t): if (!isset($S[$t])) { continue; } $n = scalar('SELECT COUNT(*) FROM ' . qi($t)); ?>
      <a class="row" href="table.php?t=<?= urlencode($t) ?>">
        <span><?= h(pretty($t)) ?></span><b><?= h($n === null ? '?' : $n) ?></b>
      </a>
    <?php endforeach; ?>
  </section>
<?php endforeach; ?>
</div>
<?php
page_footer();
