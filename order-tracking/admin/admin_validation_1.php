<?php
//created by Md. Masud Ali Reza Copyright © 2017.
//require('../config/db.php');
require('config/db.php');
$page_name="administration/index.php";
$page_title="Login Validation";
$page_desc="Login Validation";
$location="administration_index";
$clock_speed=0;
$login_session=$_SESSION['SESS_USERNAME'];
$id=$_SESSION['SESS_USERID'];
$sql="SELECT * FROM logins WHERE id='$id' and username='$login_session'";
$result = mysqli_query($conn,$sql);

define('id', 0);
define('customer_id', 1);
define('username', 2);
define('fln', 4);
define('security', 5);

while ($row=mysqli_fetch_array($result)) {
		$admin_id=trim($row[0]);
		$sec =trim($row[5]);
		$flname =trim($row[4]);
		$sec =trim($row[5]);
		
	}
//echo $flname;	
	//echo $admin_user_security;
//var_dump($sql);
?>