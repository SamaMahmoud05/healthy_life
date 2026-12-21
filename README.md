# Healthy Life Clinic

A course project with a PHP administration app for the Healthy Life Clinic database, its SQL dump, and two ERD references.

## Stack

- PHP 8.x with PDO
- MariaDB or MySQL
- Apache, commonly through XAMPP for local development

## Run locally

1. Install XAMPP with PHP 8.x and MySQL/MariaDB, then start Apache and MySQL.
2. Import `database/healthy_care_clinic.sql` into MySQL with phpMyAdmin. The dump creates and selects `healthy_care_clinic`.
3. Copy `healthy_life/` into XAMPP's `htdocs/` directory.
4. Set the database connection values in `healthy_life/config.php` if your local MySQL settings differ.
5. Configure the admin login by copying `healthy_life/config.local.php.example` to `healthy_life/config.local.php`, or by setting `HLC_ADMIN_USER` and `HLC_ADMIN_PASS_HASH` environment variables. No working default admin login is included. Do not commit local credentials.
6. Open `http://localhost/healthy_life/` in a browser.

## Repository contents

- `healthy_life/` - PHP application and its setup notes
- `database/healthy_care_clinic.sql` - schema and synthetic demo seed rows
- `docs/Doctor_Schedule.pdf` - ERD reference
- `docs/healthy_life_erd.html` - interactive ERD reference
