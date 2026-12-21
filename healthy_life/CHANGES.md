# What changed in this copy, and why

Six changes, all small and explainable. Nothing was renamed or restructured.

1. `includes/functions.php` — `label_col()`: a varchar primary key (a natural key) is now used as the
   readable label. Before, `allergy` showed `allergen_group` and `dietaryrestriction` showed
   `restriction_type` in every foreign-key dropdown, so the lists read wrong.
2. `search.php` — uses `db()` instead of opening a second PDO connection with the same settings.
3. `search.php` — the `client` table is skipped in the "all tables" loop because those rows are
   already printed above as "Matching clients"; before, clients appeared twice.
4. `table.php` — `password_hash` is shown as `••••••` in the list instead of the hash itself.
5. `config.php` + `login.php` + `config.local.php.example` — no admin credential ships with the code.
   The login is read from `config.local.php` (or `HLC_ADMIN_USER` / `HLC_ADMIN_PASS_HASH`), the stored
   value is a `password_hash()` hash verified with `password_verify()`, and the login refuses to work
   while it is not configured. `README.md` explains how to set it instead of naming a default.
6. `healthy_care_clinic.sql` — three edits: `CREATE DATABASE IF NOT EXISTS` + `USE` at the top so the
   import runs without picking the database by hand; `mealdiettype.meal_name` is now nullable because it
   duplicates `meal_id` (it blocked adding a mapping without retyping the name); and the two seed rows
   (`user`, `staff`) now hold synthetic demo values with a non-functional password hash.

Not changed on purpose (flagged in the report, left as her decision): the duplicate `diet_type_name`
column next to `diet_type_id` in `dietplan`, `client.age` beside `date_of_birth`, the 2000-row cap in
`fk_options()`, and the differences between the ERD and the SQL.

## Seed data (final)
- The single seed row in `user` is demo data: name "Demo Staff", address `demo.staff@example.com`, phone `01000000000`.
- Its `password_hash` is the literal string `!disabled-no-login!`, which is not a bcrypt hash and cannot verify against any password. The demo account cannot log in until an admin is created through the documented config path.
