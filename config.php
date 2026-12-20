<?php
declare(strict_types=1);
session_start();
date_default_timezone_set('Asia/Kolkata');
const DB_HOST='localhost', DB_NAME='fbs_hospital', DB_USER='root', DB_PASS='';
function db(): PDO {
 static $p=null;
 if(!$p) $p=new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4',DB_USER,DB_PASS,[
  PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,PDO::ATTR_EMULATE_PREPARES=>false
 ]);
 return $p;
}
function e($v): string { return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8'); }
function go($u='index.php'): never { header('Location: '.$u); exit; }
function flash($m,$t='success'): void { $_SESSION['flash']=['m'=>$m,'t'=>$t]; }
function csrf(): string { return $_SESSION['csrf']??=bin2hex(random_bytes(32)); }
function check_csrf(): void { if($_SERVER['REQUEST_METHOD']==='POST' && !hash_equals($_SESSION['csrf']??'',$_POST['csrf']??'')){http_response_code(419);exit('Invalid form token. Please refresh and try again.');} }
function current_user(): ?array { return $_SESSION['user']??null; }
function login_required(): void { if(!current_user()) go('login.php'); }
function allow_roles(array $r): void { login_required(); if(!in_array(current_user()['role'],$r,true)){http_response_code(403);exit('403 - Access denied.');} }
function valid_date($s): bool { $d=DateTime::createFromFormat('Y-m-d',(string)$s);return $d&&$d->format('Y-m-d')===$s; }
