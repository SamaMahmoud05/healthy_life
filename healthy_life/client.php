<?php
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/layout.php';
require_login();

$id = (int)($_GET['id'] ?? 0);
$st = db()->prepare('SELECT c.*, s.name AS coach_name, u.full_name AS user_name
    FROM client c
    LEFT JOIN staff s ON s.staff_id = c.assigned_coach_id
    LEFT JOIN `user` u ON u.user_id = c.user_id
    WHERE c.client_id = ?');
$st->execute([$id]);
$c = $st->fetch();
if (!$c) { flash('Client not found.', 'err'); header('Location: table.php?t=client'); exit; }

function rows(string $sql, int $id): array { $s = db()->prepare($sql); $s->execute([$id]); return $s->fetchAll(); }
function block(string $title, array $rows): void {
    echo '<h2>' . h($title) . '</h2>';
    if (!$rows) { echo '<p class="muted">Nothing recorded.</p>'; return; }
    echo '<div class="tablewrap"><table class="data"><thead><tr>';
    foreach (array_keys($rows[0]) as $h) { echo '<th>' . h($h) . '</th>'; }
    echo '</tr></thead><tbody>';
    foreach ($rows as $r) {
        echo '<tr>';
        foreach ($r as $v) { echo '<td>' . ($v === null || $v === '' ? '<span class="null">—</span>' : h($v)) . '</td>'; }
        echo '</tr>';
    }
    echo '</tbody></table></div>';
}

page_header($c['name'], 'client');
$editUrl = 'form.php?' . http_build_query(['t' => 'client', 'pk' => ['client_id' => $id]]);
?>
<div class="bar noprint">
  <a class="btn light" href="table.php?t=client">← All clients</a>
  <span class="spacer"></span>
  <a class="btn light" href="<?= h($editUrl) ?>">Edit client</a>
  <button type="button" class="btn" onclick="window.print()">Print profile</button>
</div>

<div class="profile">
  <div class="avatar"><?= h(mb_strtoupper(mb_substr($c['name'], 0, 1))) ?></div>
  <div>
    <h1><?= h($c['name']) ?></h1>
    <p class="muted"><?= h(trim(($c['age'] !== null ? $c['age'] . ' years' : '') . ' · ' . ($c['gender'] ?? ''), ' ·')) ?> · Client #<?= (int)$id ?></p>
  </div>
</div>

<div class="tabs noprint">
  <button type="button" data-tab="info" class="on">Info</button>
  <button type="button" data-tab="health">Health</button>
  <button type="button" data-tab="diet">Diet plan &amp; meals</button>
  <button type="button" data-tab="appts">Appointments</button>
  <button type="button" data-tab="pay">Payments</button>
</div>

<section class="tabpane" id="tab-info">
  <h2 class="printonly">Info</h2>
  <div class="facts">
    <?php foreach ([
      'Phone' => $c['phone'], 'Email' => $c['email'], 'Date of birth' => $c['date_of_birth'],
      'Activity level' => $c['activity_level'], 'Health coach' => $c['coach_name'],
      'Allergy notes' => $c['allergy_notes'], 'Medical notes' => $c['medical_notes'],
    ] as $label => $v): ?>
      <div class="fact"><span><?= h($label) ?></span><b><?= $v === null || $v === '' ? '—' : h($v) ?></b></div>
    <?php endforeach; ?>
  </div>
</section>

<section class="tabpane" id="tab-health" hidden>
  <h2 class="printonly">Health</h2>
  <?php
  block('Allergies', rows("SELECT allergy_name AS `Allergy`, diagnosed_date AS `Diagnosed`, CASE WHEN carries_epipen = 1 THEN 'Yes' ELSE 'No' END AS `Carries EpiPen` FROM clientallergy WHERE client_id = ?", $id));
  block('Chronic diseases', rows("SELECT chronic_disease_name AS `Disease`, diagnosed_date AS `Diagnosed`, notes AS `Notes` FROM clientdisease WHERE client_id = ?", $id));
  block('Dietary restrictions', rows("SELECT restriction_name AS `Restriction`, start_date AS `Since`, notes AS `Notes` FROM clientrestriction WHERE client_id = ?", $id));
  block('Health assessments', rows("SELECT assessment_date AS `Date`, weight_kg AS `Weight kg`, height_cm AS `Height cm`, bmi AS `BMI`, blood_pressure AS `Blood pressure`, heart_rate AS `Heart rate`, notes AS `Notes` FROM healthassessment WHERE client_id = ? ORDER BY assessment_date DESC", $id));
  block('Medical records', rows("SELECT r.visit_date AS `Visit`, s.name AS `Doctor`, r.diagnosis AS `Diagnosis`, r.treatment AS `Treatment` FROM medicalrecord r LEFT JOIN staff s ON s.staff_id = r.doctor_id WHERE r.client_id = ? ORDER BY r.visit_date DESC", $id));
  block('Lab results', rows("SELECT test_date AS `Date`, test_name AS `Test`, result_value AS `Result`, unit AS `Unit`, normal_range AS `Normal range` FROM labtestresult WHERE client_id = ? ORDER BY test_date DESC", $id));
  block('Goals', rows("SELECT g.goal_type AS `Goal`, g.target_value AS `Target`, g.start_date AS `Start`, g.target_date AS `Target date`, g.status AS `Status`, s.name AS `Coach` FROM clientgoal g LEFT JOIN staff s ON s.staff_id = g.coach_id WHERE g.client_id = ?", $id));
  block('Progress', rows("SELECT record_date AS `Date`, weight_kg AS `Weight kg`, body_fat_pct AS `Body fat %`, waist_cm AS `Waist cm`, notes AS `Notes` FROM progressrecord WHERE client_id = ? ORDER BY record_date DESC", $id));
  ?>
</section>

<section class="tabpane" id="tab-diet" hidden>
  <h2 class="printonly">Diet plan &amp; meals</h2>
  <?php
  block('Diet plans', rows("SELECT p.plan_id AS `Plan`, p.diet_type_name AS `Diet`, s.name AS `Diet planner`, p.daily_calorie_target AS `Calories/day`, p.start_date AS `Start`, p.end_date AS `End`, p.approval_status AS `Status` FROM dietplan p LEFT JOIN staff s ON s.staff_id = p.planner_id WHERE p.client_id = ?", $id));
  block('Planned meals', rows("SELECT pm.plan_id AS `Plan`, pm.day_number AS `Day`, pm.meal_slot AS `Slot`, m.meal_name AS `Meal`, m.calories AS `Calories` FROM dietplanmeal pm JOIN dietplan p ON p.plan_id = pm.plan_id JOIN meal m ON m.meal_id = pm.meal_id WHERE p.client_id = ? ORDER BY pm.plan_id, pm.day_number", $id));
  ?>
</section>

<section class="tabpane" id="tab-appts" hidden>
  <h2 class="printonly">Appointments</h2>
  <?php block('Appointments', rows("SELECT a.scheduled_at AS `When`, s.name AS `With`, a.appointment_type AS `Type`, a.duration_min AS `Minutes`, a.status AS `Status` FROM appointment a LEFT JOIN staff s ON s.staff_id = a.staff_id WHERE a.client_id = ? ORDER BY a.scheduled_at DESC", $id)); ?>
</section>

<section class="tabpane" id="tab-pay" hidden>
  <h2 class="printonly">Payments</h2>
  <?php
  block('Subscriptions', rows("SELECT p.package_name AS `Package`, cs.start_date AS `Start`, cs.end_date AS `End`, cs.status AS `Status`, cs.meals_remaining AS `Meals left` FROM clientsubscription cs LEFT JOIN subscriptionpackage p ON p.package_id = cs.package_id WHERE cs.client_id = ?", $id));
  block('Meal orders', rows("SELECT order_id AS `Order`, order_date AS `Date`, status AS `Status`, total_amount AS `Total` FROM mealorder WHERE client_id = ? ORDER BY order_date DESC", $id));
  block('Invoices', rows("SELECT invoice_id AS `Invoice`, invoice_date AS `Date`, total_amount AS `Total`, status AS `Status` FROM invoice WHERE client_id = ? ORDER BY invoice_date DESC", $id));
  block('Payments', rows("SELECT payment_date AS `Date`, amount AS `Amount`, method AS `Method`, status AS `Status` FROM payment WHERE client_id = ? ORDER BY payment_date DESC", $id));
  ?>
</section>

<script>
(function () {
  var tabs = document.querySelectorAll('.tabs button'), panes = document.querySelectorAll('.tabpane');
  function show(n) {
    tabs.forEach(function (b) { b.classList.toggle('on', b.dataset.tab === n); });
    panes.forEach(function (p) { p.hidden = p.id !== 'tab-' + n; });
    try { history.replaceState(null, '', '#' + n); } catch (e) {}
  }
  tabs.forEach(function (b) { b.onclick = function () { show(b.dataset.tab); }; });
  var h = location.hash.slice(1);
  if (h && document.getElementById('tab-' + h)) { show(h); }
})();
</script>
<?php page_footer();
