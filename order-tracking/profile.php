<?php
session_start();
ob_start();
if(isset($_REQUEST['login_session'])){
	$login_session=$_REQUEST['login_session'];
}
if(isset($_REQUEST['f_action'])){
	$f_action=$_REQUEST['f_action'];
}
if(isset($_REQUEST['pass_1'])){
	$pass_1=$_REQUEST['pass_1'];
}
if(isset($_REQUEST['name_1'])){
	$name_1=$_REQUEST['name_1'];
}
if(isset($_REQUEST['mrr'])){
	$mrr=$_REQUEST['mrr'];
}
if(isset($_REQUEST['MasterKey'])){
	$MasterKey=$_REQUEST['MasterKey'];
}
require('config/db.php');
require("admin/admin_validation_1.php");
include("config/config.php");
$page_name="admin/index.php";
$page_title=$page_title;
$page_desc=$page_desc;
$location="administration_index";
$clock_speed=0;
$ip=$_SERVER['REMOTE_ADDR'];
//$baseref='http://localhost/astl_v1/';
?>

<!-- === BEGIN HEADER === -->
<!DOCTYPE html>
<!--[if IE 8]> <html lang="en" class="ie8"> <![endif]-->
<!--[if IE 9]> <html lang="en" class="ie9"> <![endif]-->
<!--[if !IE]><!-->
<html lang="en">
    <!--<![endif]-->
    <head>
        <!-- Title -->
        <title>My Profile</title>
        <!-- Meta -->
        <meta http-equiv="content-type" content="text/html; charset=utf-8" />
        <meta name="description" content="">
        <meta name="author" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
        <!-- Favicon -->
        <link href="" rel="shortcut icon">
        <!-- Bootstrap Core CSS -->
        <link rel="stylesheet" href="admin/assets/css/bootstrap.css" rel="stylesheet">
        <!-- Template CSS -->
        <link rel="stylesheet" href="admin/assets/css/animate.css" rel="stylesheet">
        <link rel="stylesheet" href="admin/assets/css/font-awesome.css" rel="stylesheet">
        <link rel="stylesheet" href="admin/assets/css/nexus.css" rel="stylesheet">
        <link rel="stylesheet" href="admin/assets/css/responsive.css" rel="stylesheet">
        <link rel="stylesheet" href="admin/assets/css/custom.css" rel="stylesheet">
        <!-- Google Fonts-->
        <link rel='stylesheet' href='http://fonts.googleapis.com/css?family=Kreon:300,400,700'>   
    </head>
    <body>

            <!-- Phone/Email -->
            <?php
            	//include('header_footer/top_email_nav.php');
            ?>
            <div id="pre-header" class="background-gray-lighter">
                <div class="container no-padding">
                    <div class="row hidden-xs">
						<div class="col-sm-12 padding-vert-5">
										<?php				
							if(isset($_SESSION['SESS_LOGGEDIN']))
							{
							echo "Logged in as <strong>" . $_SESSION['SESS_USERNAME']. "</strong>[<a href='" . $baseref. "logout.php'>logout</a>]";
							echo "&nbsp;|&nbsp;[<a href='index.php'><i class=icon_profile></i>admin</a>]";
							}
							else
							{				
							echo "<strong>[<a href='login.php'><strong>Login</strong> </a>]";echo'&nbsp;';
							echo "<strong>[<a href='".$baseref."create_user?f_action=create_user'><strong>Signup</strong> </a>]";
							}
							?>
						</div>
                    </div>
                </div>
            </div>
            
            <!-- End Phone/Email -->
            <!-- Header -->
           <h1 style="text-align:center; font-family:Kreon; color:#FD8121; font-size:30pt"><b>...We are here to say something...</b></h1>
            <!-- End Header -->
            <!-- Top Menu -->
            <div id="hornav" class="bottom-border-shadow">
                <div class="container no-padding border-bottom">
                    <div class="row">
                        <div class="col-md-11 no-padding">
                            <div class="visible-lg">
                                <?php
                                	include("admin/nav/top_nav.php");
                                ?>
                            </div>
                        </div>  
						<div class="col-md-1 no-padding">
                            <div class="visible-lg" style="text-align:right">
                                <img src="create_user/uploads/<?php echo $path; ?>" height="60">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- End Top Menu -->
            <!-- === END HEADER === -->
            <!-- === BEGIN CONTENT === -->
            
            <div id="icons" class="bottom-border-shadow">
                <div class="container background-grey bottom-border">
                    <div class="row padding-vert-60">
                        <!-- blog -->
						<?php 
							if ($f_action=='view'){
						?>
                        <div class="col-md-12 text-center">
<?php
$tbl_name="logins"; // Table name 
$sql="SELECT * FROM $tbl_name where id=$admin_id";
// OREDER BY id DESC is order result by descending 
//define('id', 0);
define('username', 2);
define('password', 3);
define('fln', 4);
define('path', 6);
$result=mysqli_query($conn,$sql);
//var_dump($sql);
?>
<table width="90%" border="0" align="center" cellpadding="3" cellspacing="1" bgcolor="#CCCCCC">


<?php
//while($rows=mysql_fetch_array($result)){ // Start looping table row 
while ($rows = mysqli_fetch_array($result)) {
	$id=trim($rows[0]);
	$user=trim($rows[2]);
	$pass=trim($rows[3]);
	$name=trim($rows[4]);
	$path=trim($rows[6]);
	//$datetime=trim($rows[5]);
	//$view=trim($rows[6]);
	//$reply=trim($rows[7]);
	//echo $datetime;
?>
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b>User Name</b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<?php echo $user; ?>
</td>
</tr>
<tr><td colspan="5" bogcolor="#f1f1f1" height="1px"></td></tr>
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b>Password</b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<?php echo $pass; ?>
</td>
</tr>
<tr><td colspan="5" bogcolor="#dddddd" height="1px"></td></tr>
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b>Name</b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<?php echo $name; ?>
</td>
</tr>
<tr><td colspan="5" bogcolor="#dddddd" height="1px"></td></tr>
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b>Your Image</b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<img src="create_user/uploads/<?php echo $path; ?>" height="100">
</td>
</tr>
<tr><td colspan="5" bogcolor="#dddddd" height="1px"></td></tr>
<?php
// Exit looping and close connection 
}
//mysqli_close();
?>
<tr>
<td colspan="5" align="right" bgcolor="#E6E6E6"></td>
</tr>
</table>
<p align="right">
<?php
if(isset($_SESSION['SESS_LOGGEDIN']))
{
echo"[<a href='" . $baseref. "logout.php'>logout</a>]";
echo "<strong>[<a href='create_topic.php'><strong>Create New Topic</strong> </a>]";
}
else
{				
echo "<strong><a href='login.php'><strong>Login</strong> </a> ";
}
?>
</p>
                        </div>
						<?php }else if($f_action=='amend'){ ?>
						<div class="col-md-12 text-center">
<?php
$tbl_name="logins"; // Table name 
$sql="SELECT * FROM $tbl_name where id=$admin_id";
// OREDER BY id DESC is order result by descending 
//define('id', 0);
define('username', 2);
define('password', 3);
define('fln', 4);
define('path', 6);
$result=mysqli_query($conn,$sql);
//var_dump($sql);
?>
<table width="90%" border="0" align="center" cellpadding="3" cellspacing="1" bgcolor="#CCCCCC">


<?php
//while($rows=mysql_fetch_array($result)){ // Start looping table row 
while ($rows = mysqli_fetch_array($result)) {
	$id=trim($rows[0]);
	$user=trim($rows[2]);
	$pass=trim($rows[3]);
	$name=trim($rows[4]);
	$path=trim($rows[6]);
	//$datetime=trim($rows[5]);
	//$view=trim($rows[6]);
	//$reply=trim($rows[7]);
	//echo $datetime;
}
?>
<?php
if($mrr=='007')
{
	echo'<b><font color="green">Amend successful!!!</b></font>';
}

?>
<form name="amend_profile" action="" method="post">
<input type="hidden" name="f_action" value="amend_now">
<input type="hidden" name="MasterKey" value="<?php echo $id; ?>">
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b>User Name</b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<input type="text" name="name" value="<?php echo $user; ?>" class="form-control" disabled>
</td>
</tr>
<tr><td colspan="5" bgcolor="#f1f1f1" height="1px"></td></tr>
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b>Password</b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<input type="text" name="pass_1" value="<?php echo $pass; ?>" class="form-control">
</td>
</tr>
<tr><td colspan="5" bogcolor="#dddddd" height="1px"></td></tr>
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b>Name</b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<input type="text" name="name_1" value="<?php echo $name; ?>" class="form-control">
</td>
</tr>
<tr><td colspan="5" bogcolor="#dddddd" height="1px"></td></tr>
<tr>
<td width="2%" bgcolor="#dddddd">&nbsp;</td>
<td width="30%" align="left" bgcolor="#dddddd"><b></b></td>
<td width="2%" bgcolor="#FFFFFF">&nbsp;</td>
<td bgcolor="#FFFFFF" align="left">
<input type="submit" name="submit" value="Amend Now!!!" class="form-control">
</td>
</tr>
</form>
<tr>
<td colspan="5" align="right" bgcolor="#E6E6E6"></td>
</tr>
</table>
<p align="right">
<?php
if(isset($_SESSION['SESS_LOGGEDIN']))
{
echo"[<a href='" . $baseref. "logout.php'>logout</a>]";
echo "<strong>[<a href='create_topic.php'><strong>Create New Topic</strong> </a>]";
}
else
{				
echo "<strong><a href='login.php'><strong>Login</strong> </a> ";
}
?>
</p>
                        </div>
						<?php }else if ($f_action=='amend_now'){ ?>
						
						<?php
						$update_profile="update logins
						set password='$pass_1',
						fln='$name_1' where id='$MasterKey'";
						$result_update=mysqli_query($conn,$update_profile);
						if ($result_update){
							echo " <script> window.location='?f_action=amend&mrr=007' </script> ";
						}
						//var_dump($update_profile);
						?>
						
						
						<?php }?>
                        <!-- //blog -->
                    </div>
                </div>
            </div>

            
            <!-- End Portfolio -->
            <!-- === END CONTENT === -->
            <div style="height:10px"></div>
<?php
	include ('admin/header_footer/footer.php');
?>
            <!-- JS -->
            <script type="text/javascript" src="admin/assets/js/jquery.min.js" type="text/javascript"></script>
            <script type="text/javascript" src="admin/assets/js/bootstrap.min.js" type="text/javascript"></script>
            <script type="text/javascript" src="admin/assets/js/scripts.js"></script>
            <!-- Isotope - Portfolio Sorting -->
            <script type="text/javascript" src="admin/assets/js/jquery.isotope.js" type="text/javascript"></script>
            <!-- Mobile Menu - Slicknav -->
            <script type="text/javascript" src="admin/assets/js/jquery.slicknav.js" type="text/javascript"></script>
            <!-- Animate on Scroll-->
            <script type="text/javascript" src="admin/assets/js/jquery.visible.js" charset="utf-8"></script>
            <!-- Sticky Div -->
            <script type="text/javascript" src="admin/assets/js/jquery.sticky.js" charset="utf-8"></script>
            <!-- Slimbox2-->
            <script type="text/javascript" src="admin/assets/js/slimbox2.js" charset="utf-8"></script>
            <!-- Modernizr -->
            <script src="admin/assets/js/modernizr.custom.js" type="text/javascript"></script>
            <!-- End JS -->
    </body>
</html>
<!-- === END FOOTER === -->