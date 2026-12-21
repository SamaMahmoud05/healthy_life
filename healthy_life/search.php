<?php
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/layout.php';
require_login();

$db = db();   // same connection and options as every other page
$q = trim((string)($_GET['q'] ?? ''));

function search_table(array $rows): void {
    if (!$rows) { echo '<p>No results.</p>'; return; }
    echo '<div><table><tr>';
    foreach (array_keys($rows[0]) as $c) echo "<th>" . h($c) . '</th>';
    echo '</tr>';
    foreach ($rows as $r) {
        echo '<tr>';
        foreach ($r as $v) echo "<td>" . h((string)$v) . '</td>';
        echo '</tr>';
    }
    echo '</table></div>';
}

page_header('Search', 'search');
?>
<h1>Search</h1>
<p>Type a name, age, ID, allergy, meal, diet planner or any other word in the search bar.</p>
<?php
if ($q !== '') {
    $like = '%' . addcslashes($q, '%_\\') . '%';
    $sql = "SELECT * FROM (SELECT c.client_id AS `ID`, c.name AS `Name`, c.age AS `Age`, c.phone AS `Phone`, c.email AS `Email`,
            GROUP_CONCAT(DISTINCT s.name) AS `Diet planner`,
            GROUP_CONCAT(DISTINCT a.allergy_name) AS `Allergies`,
            GROUP_CONCAT(DISTINCT p.diet_type_name) AS `Diet`,
            GROUP_CONCAT(DISTINCT m.meal_name) AS `Meals`
        FROM client c
        LEFT JOIN dietplan p ON p.client_id = c.client_id
        LEFT JOIN staff s ON s.staff_id = p.planner_id
        LEFT JOIN clientallergy a ON a.client_id = c.client_id
        LEFT JOIN dietplanmeal pm ON pm.plan_id = p.plan_id
        LEFT JOIN meal m ON m.meal_id = pm.meal_id
        GROUP BY c.client_id
        ) AS x
        WHERE CONCAT_WS(' ', `ID`, `Name`, `Age`, `Phone`, `Email`, `Diet planner`, `Allergies`, `Diet`, `Meals`) LIKE ?";
    $st = $db->prepare($sql);
    $st->execute([$like]);
    echo '<h2>Matching clients</h2>';
    search_table($st->fetchAll());
    echo '<h2>Matches in all tables</h2>';

    // Read every table and column from the database itself
    $cols = $db->query("SELECT TABLE_NAME AS t, COLUMN_NAME AS c FROM information_schema.COLUMNS
                        WHERE TABLE_SCHEMA = DATABASE() ORDER BY TABLE_NAME, ORDINAL_POSITION")->fetchAll();
    $tables = [];
    foreach ($cols as $row) {
        if ($row['c'] !== 'password_hash') $tables[$row['t']][] = '`' . str_replace('`', '``', $row['c']) . '`';
    }

    $found = false;
    foreach ($tables as $table => $list) {
        if ($table === 'client') { continue; }   // already shown as "Matching clients" above
        $conditions = implode(' OR ', array_map(fn($c) => "$c LIKE ?", $list));
        $st = $db->prepare('SELECT ' . implode(', ', $list) . ' FROM `' . str_replace('`', '``', $table)
                           . "` WHERE $conditions LIMIT 50");
        $st->execute(array_fill(0, count($list), $like));
        $rows = $st->fetchAll();
        if ($rows) {
            $found = true;
            echo '<h3>' . h($table) . '</h3>';
            search_table($rows);
        }
    }
    if (!$found) echo '<p>No results.</p>';
}
page_footer();
