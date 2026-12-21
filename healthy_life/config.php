<?php
// ---- Database connection (XAMPP defaults) ----
define('DB_HOST', 'localhost');
define('DB_NAME', 'healthy_care_clinic');
define('DB_USER', 'root');
define('DB_PASS', '');          // XAMPP root has no password by default

// ---- Website login ----
// No credential is shipped with this code. Create config.local.php next to this file
// (copy config.local.php.example) or set the environment variables below.
if (is_file(__DIR__ . '/config.local.php')) { require __DIR__ . '/config.local.php'; }
if (!defined('ADMIN_USER')) { define('ADMIN_USER', (string)getenv('HLC_ADMIN_USER')); }
if (!defined('ADMIN_PASS_HASH')) { define('ADMIN_PASS_HASH', (string)getenv('HLC_ADMIN_PASS_HASH')); }

define('PAGE_SIZE', 15);
define('SITE_NAME', 'Healthy Life Clinic');

// Sidebar groups. Any table not listed here appears under "Other".
define('MODULES', [
  'Users & Staff' => ['user','staff','doctor','dietplanner','healthcoach','doctorschedule','staffshift'],
  'Clients & Health' => ['client','healthassessment','medicalrecord','labtestresult','clientgoal','appointment',
                         'allergy','clientallergy','dietaryrestriction','clientrestriction','disease','clientdisease','diseaserestriction'],
  'Nutrition & Plans' => ['diettype','dietplan','dietplanmeal','progressrecord','subscriptionpackage','clientsubscription'],
  'Kitchen & Meals' => ['meal','mealdiettype','ingredient','mealingredient','ingredientallergy','restrictioningredient',
                        'ingredientsubstitute','branch','kitchen','kitchenstaff','dailymealdispatch'],
  'Supply & Inventory' => ['supplier','supplieringredient','supplyorder','supplyorderitem','batchexpiry','inventory','stocktransaction'],
  'Orders & Delivery' => ['mealorder','orderitem','invoice','invoicelineitem','payment','deliverystaff','deliverystaffphone',
                          'deliveryroute','delivery','mealreview'],
]);

// Friendly names (optional; others are shown with the raw table name)
define('TABLE_LABELS', [
  'batchexpiry'=>'Batch Expiry','clientallergy'=>'Client Allergy','clientdisease'=>'Client Disease','clientgoal'=>'Client Goal',
  'clientrestriction'=>'Client Restriction','clientsubscription'=>'Client Subscription','dailymealdispatch'=>'Daily Meal Dispatch',
  'deliveryroute'=>'Delivery Route','deliverystaff'=>'Delivery Staff','deliverystaffphone'=>'Delivery Staff Phone',
  'dietaryrestriction'=>'Dietary Restriction','dietplan'=>'Diet Plan','dietplanmeal'=>'Diet Plan Meal','dietplanner'=>'Diet Planner',
  'diettype'=>'Diet Type','diseaserestriction'=>'Disease Restriction','doctorschedule'=>'Doctor Schedule','healthassessment'=>'Health Assessment',
  'healthcoach'=>'Health Coach','ingredientallergy'=>'Ingredient Allergy','ingredientsubstitute'=>'Ingredient Substitute',
  'invoicelineitem'=>'Invoice Line Item','kitchenstaff'=>'Kitchen Staff','labtestresult'=>'Lab Test Result','mealdiettype'=>'Meal Diet Type',
  'mealingredient'=>'Meal Ingredient','mealorder'=>'Meal Order','mealreview'=>'Meal Review','medicalrecord'=>'Medical Record',
  'orderitem'=>'Order Item','progressrecord'=>'Progress Record','restrictioningredient'=>'Restriction Ingredient','staffshift'=>'Staff Shift',
  'stocktransaction'=>'Stock Transaction','subscriptionpackage'=>'Subscription Package','supplieringredient'=>'Supplier Ingredient',
  'supplyorder'=>'Supply Order','supplyorderitem'=>'Supply Order Item',
]);
