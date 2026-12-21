# Healthy Life Clinic – PHP admin website

A PHP + MySQL (PDO) website that gives **every table** of your `healthy_care_clinic` database its own
list, search, sort, add, edit and delete pages. It reads your structure automatically
(tables, columns, primary keys, foreign keys), so new tables appear without editing code.

## Install (XAMPP on Windows)
1. Start **Apache** and **MySQL** in the XAMPP control panel.
2. Copy this whole folder to `C:\xampp\htdocs\healthy_life`.
3. Make sure the database `healthy_care_clinic` exists in phpMyAdmin (import your `.sql` if needed).
4. Open `config.php` and check `DB_USER` / `DB_PASS` (XAMPP default: `root` and an empty password).
5. **Set the admin login.** No username or password is stored in the code:
   * copy `config.local.php.example` to `config.local.php`
   * generate a hash of your password: `php -r "echo password_hash('your-password', PASSWORD_DEFAULT), PHP_EOL;"`
   * put the hash in `config.local.php` as `ADMIN_PASS_HASH` and choose your `ADMIN_USER`
   * `config.local.php` is personal, so do not upload it with the project
6. Open http://localhost/healthy_life/ and log in with the username and password you set.

## What you get
* **Dashboard** with counts and a tile for each of the 54 tables, grouped like your ERD.
* **List pages**: search across all columns, click a header to sort, 15 rows per page.
* **Forms**: foreign keys become dropdowns, booleans become Yes/No, dates use date pickers.
* **Safe deletes**: if a row is still used by other tables you get a clear message.
* The website never changes your table structure.

## Files
`index.php` dashboard · `table.php` list · `form.php` add/edit · `delete.php` · `login.php` / `logout.php`
`client.php` one client's full profile (health, diet, appointments, payments)
`config.php` settings and sidebar groups · `config.local.php.example` admin login (copy to `config.local.php`)
`includes/functions.php` database + schema reader · `includes/layout.php` page shell · `assets/style.css`

## Good to know
* One generic form is used for all tables, so tables with composite keys (e.g. `clientallergy`) work too.
* A `user.password_hash` field is entered as a normal password and stored with `password_hash()`.
* Fields marked * are NOT NULL in your database. `mealdiettype.meal_name` duplicates `meal_id`,
  so it is optional: a meal/diet-type mapping needs only the two keys.
* The login is a single admin account taken from `config.local.php` (or the environment variables
  `HLC_ADMIN_USER` / `HLC_ADMIN_PASS_HASH`). It is not linked to the `user` table yet.
