<?php
session_start();
require("config/db.php");
if(isset($_REQUEST['passBox'])){
	$pass=$_REQUEST['passBox'];
}
if(isset($_SESSION['SESS_LOGGEDIN'])) {
header("Location: " . $baseref);
}

if(isset($_POST['submit']))
{
$loginsql = "SELECT * FROM tbl_customer WHERE email = '" . $_POST['userBox']. "' AND pass = password('$pass')";
//var_dump($loginsql);
//exit;
$loginres = mysqli_query($conn,$loginsql);
$numrows = mysqli_num_rows($loginres);

if($numrows == 1)
{
$loginrow = mysqli_fetch_assoc($loginres);

$_SESSION['SESS_LOGGEDIN'] = 1;
$_SESSION['SESS_USERNAME'] = $loginrow['name'];
$_SESSION['SESS_USERID'] = $loginrow['id'];
$ordersql = "SELECT id FROM orders WHERE customer_id = " . $_SESSION['SESS_USERID'] . " AND status < 2";
//var_dump($ordersql);
$orderres = mysqli_query($conn,$ordersql);
//$orderrow = mysql_fetch_assoc($orderres);
$orderrow = mysqli_fetch_array($orderres);
$_SESSION['SESS_ORDERNUM'] = $orderrow['id'];
//header("Location: " . $baseref);
echo " <script> window.location='orderdetails.php' </script> ";
}
else
{
	//echo " <script> window.location='http://" .$_SERVER['HTTP_HOST']. $_SERVER['SCRIPT_NAME'] . "?error=1")' </script> ";
//header("Location: http://" .$_SERVER['HTTP_HOST']. $_SERVER['SCRIPT_NAME'] . "?error=1");
echo 'Something is wrong, please talk to your administrator';
}
}

else
{
//require("header.php");
?>
<!DOCTYPE html>
<html lang="en">

<head>
 <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="">
  <meta name="author" content="Md. Masud Ali Reza">
  <meta name="keyword" content="">
  <link href="" rel="shortcut icon">

  <title>Login  | Order Tracking</title>

  <!-- Bootstrap CSS -->
  <link href="admin/css/bootstrap.min.css" rel="stylesheet">
  <!-- bootstrap theme -->
  <link href="admin/css/bootstrap-theme.css" rel="stylesheet">
  <!--external css-->
  <!-- font icon -->
  <link href="admin/css/elegant-icons-style.css" rel="stylesheet" />
  <link href="admin/css/font-awesome.css" rel="stylesheet" />
  <!-- Custom styles -->
  <link href="admin/css/style.css" rel="stylesheet">
  <link href="admin/css/style-responsive.css" rel="stylesheet" />

  <!-- HTML5 shim and Respond.js IE8 support of HTML5 -->
  <!--[if lt IE 9]>
    <script src="js/html5shiv.js"></script>
    <script src="js/respond.min.js"></script>
    <![endif]-->
</head>
<body class="login-img3-body">
  <div class="container">
<form action="" method="POST" class="login-form">
<div class="login-wrap">
<p class="login-img"><i class="icon_lock_alt"></i></p>
	
	
	<div class="input-group">
	<span class="input-group-addon"><i class="icon_profile"></i></span>
	<input type="textbox" name="userBox" class="form-control" placeholder=" Username please" required >
	</div>
	<div class="input-group">
    <span class="input-group-addon"><i class="icon_key_alt"></i></span>
	<input type="password" name="passBox" class="form-control" placeholder=" Passcode please" required>
	</div>
	<label class="checkbox">     
                <span class="pull-right"> <a href="mailto:masud_al@yahoo.com"> Forgot Password?</a></span>
    </label>
	<input type="submit" name="submit" class="btn btn-primary btn-lg btn-block" value="Log in">	
	
</div>
</form>

<?php
}
//require("footer.php");
?>
