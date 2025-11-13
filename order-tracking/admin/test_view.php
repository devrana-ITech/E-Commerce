<?php
session_start();
ob_start();
if(isset($_REQUEST['login_session'])){
	$login_session=$_REQUEST['login_session'];
}
require('../config/db.php');
require("admin_validation.php");
include("../config/config.php");
$page_name="admin/index.php";
$page_title=$page_title;
$page_desc=$page_desc;
$location="administration_index";
$clock_speed=0;
$ip=$_SERVER['REMOTE_ADDR'];
//$baseref='http://localhost/astl_v1/';
?>
<?php				
				if(isset($_SESSION['SESS_LOGGEDIN']))
				{
				echo "Logged in as <strong>" . $_SESSION['SESS_USERNAME']. "</strong>[<a href='" . $baseref. "logout.php'>logout</a>]";
				echo "</strong><a href='../logout.php'><i class=icon_key_alt></i>logout</a>&nbsp;|&nbsp;<a href='index.php'><i class=icon_profile></i>admin</a>";
				}
				else
				{				
				echo " <script> window.location='../login.php' </script> ";
				}
				?>
				</li>