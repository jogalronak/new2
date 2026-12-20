<?php require_once 'config.php'; login_required(); $me=current_user(); $flash=$_SESSION['flash']??null; unset($_SESSION['flash']); ?>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>FBS Hospital Ward Management</title><link rel="stylesheet" href="assets/style.css"><script defer src="assets/app.js"></script></head><body>
<aside class="sidebar"><div class="brand">✚ FBS Hospital</div><div class="role"><?=e($me['role'])?> Portal</div>
<a href="index.php">Dashboard</a>
<?php if($me['role']==='Admin'): ?><a href="wards.php">Ward & Bed Setup</a><a href="roster.php">Nurse Shift Roster</a><a href="reports.php">Reports & CSV</a><?php endif; ?>
<?php if(in_array($me['role'],['Admin','Nurse'])): ?><a href="admit.php">Patient Admission</a><a href="patients.php">Patients / Bed Assignment</a><?php endif; ?>
<?php if($me['role']==='Doctor'): ?><a href="my_patients.php">My Patients</a><?php endif; ?>
<?php if($me['role']==='Admin'): ?><a href="patients.php">Admissions & Discharge</a><?php endif; ?>
<a href="logout.php">Logout</a></aside><main class="main"><header><div><b>Hospital Ward Management System</b><small>Care operations • <?=date('d M Y')?></small></div><span><?=e($me['name'])?> · <?=e($me['role'])?></span></header>
<?php if($flash): ?><div class="alert <?=e($flash['t'])?>"><?=e($flash['m'])?></div><?php endif; ?>
