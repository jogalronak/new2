FBS HOSPITAL WARD MANAGEMENT SYSTEM
==================================

REQUIREMENTS
- XAMPP (Apache + MySQL), PHP 8.0+ recommended
- Browser

INSTALLATION (NO INSTALL.PHP)
1. Extract this folder into: C:\xampp\htdocs\FBS_Hospital_Ward_Management_System_No_Install
2. Start Apache and MySQL in XAMPP Control Panel.
3. Open http://localhost/phpmyadmin
4. Select Import, choose the included schema.sql file, and click Import. This creates the fbs_hospital database and all FBS_ tables plus demo accounts.
5. If your MySQL root password is not blank, update DB_PASS in config.php.
6. Open: http://localhost/FBS_Hospital_Ward_Management_System_No_Install/login.php

DEMO LOGIN
Admin  : admin@fbs.local  / admin123
Nurse  : nurse@fbs.local  / nurse123
Doctor : doctor@fbs.local / doctor123

FEATURES
- Role-based login (Admin, Nurse, Doctor)
- Ward and bed setup; unique bed number per ward
- Patient admission with doctor selection and available-bed assignment
- Bed status update with transaction and row lock
- Nurse shift roster
- Patient discharge; automatic minimum-one-day bed charge bill
- Doctor's own admitted patient list
- Admin occupancy dashboard
- Date-filtered revenue report and CSV export

DATABASE
Database: fbs_hospital
All application tables use the required FBS_ prefix:
FBS_users, FBS_wards, FBS_beds, FBS_patients, FBS_admissions,
FBS_nurse_roster, FBS_bills.

NOTES
- Billing is based on the ward's daily bed charge and rounded up to whole days, with a minimum of one day.
- This is an academic/demo application. Before production use, add HTTPS, stronger operational monitoring,
  backups, audit logging, configurable billing rules, and formal clinical/privacy compliance review.
- Change demo passwords before sharing or deployment.
