<?php
require_once __DIR__ . '/includes/functions.php';
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $u = (string)($_POST['username'] ?? ''); $p = (string)($_POST['password'] ?? '');
    $configured = (ADMIN_USER !== '' && ADMIN_PASS_HASH !== '');
    if ($configured && hash_equals(ADMIN_USER, $u) && password_verify($p, ADMIN_PASS_HASH)) {
        session_regenerate_id(true);
        $_SESSION['logged_in'] = true;
        header('Location: index.php'); exit;
    }
    $error = $configured ? 'Wrong username or password.' : 'Admin login is not configured yet: see the README.';
}
?><!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Login – <?= h(SITE_NAME) ?></title><style>
:root{--p:#7c4dff}
*{box-sizing:border-box}
body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:20px;background:#09070d;color:#e9e2ff;font-family:"Segoe UI",system-ui,Arial,sans-serif;font-size:15px}
form{width:100%;max-width:420px;padding:40px 36px;background:#15101f;border:1px solid #33264f;border-radius:24px;box-shadow:0 20px 60px rgba(124,77,255,.18)}
h1{text-align:center;margin:0 0 6px;font-size:26px}
.muted{text-align:center;margin:0 0 24px;color:#a597c9}
label{display:block;margin-top:16px;font-weight:600}
input{display:block;width:100%;margin-top:6px;padding:12px 16px;font:inherit;color:#e9e2ff;background:#09070d;border:1px solid #4a3975;border-radius:12px}
input:focus{outline:2px solid var(--p);outline-offset:1px}
.btn{width:100%;margin-top:28px;padding:12px;font:inherit;color:#fff;background:var(--p);border:0;border-radius:999px;cursor:pointer}
.flash{background:#3a0f1c;color:#ff9db0;border-radius:12px;padding:10px 16px;margin-bottom:8px}
</style></head>
<body class="loginpage"><form method="post" class="card login">
<h1><?= h(SITE_NAME) ?></h1><p class="muted">Sign in to manage the database</p>
<?php if ($error): ?><div class="flash err"><?= h($error) ?></div><?php endif; ?>
<input type="hidden" name="csrf" value="<?= h(csrf_token()) ?>">
<label>Username<input placeholder="Enter your username" name="username" autofocus required></label>
<label>Password<input placeholder="Enter your password" type="password" name="password" required></label>
<button class="btn" type="submit">Log in</button></form></body></html>
