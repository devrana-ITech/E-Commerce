<? 
/* Include Files *********************/
session_start();
ob_start();
if(isset($_REQUEST['login_session'])){
	$login_session=$_REQUEST['login_session'];
}
require("admin/admin_validation.php");
include("config/db.php");

//include("../Login/login.php");
/*************************************/
?>
<?php
if(isset($_SESSION['SESS_LOGGEDIN']))
{
echo "Logged in as <strong>" . $_SESSION['SESS_USERNAME']. "</strong>[<a href='" . $baseref. "logout.php'>logout</a>]";
}
else
{				
echo " <script> window.location='login.php' </script> ";
}
/*
if(isset($_SESSION['SESS_LOGGEDIN']))
{
echo "Logged in as <strong>" . $_SESSION['SESS_USERNAME']. "</strong>[<a href='" . $baseref. "logout.php'>logout</a>]";
echo "</strong><a href='logout.php'><i class=icon_key_alt></i>logout</a>&nbsp;|&nbsp;<a href='index.php'><i class=icon_profile></i>admin</a>";
}
else
{				
echo " <script> window.location='login.php' </script> ";
}
*/
?>
<?php
//$host="localhost"; // Host name 
//$username="masud"; // Mysql username 
//$username="root"; // Mysql username 
//$password="bismillah"; // Mysql password 
//$password=""; // Mysql password 
//$db_name="blog"; // Database name 
$conn = mysqli_connect("localhost","root","","blog");
// Check connection
if (mysqli_connect_errno())
  {
  echo "Failed to connect to MySQL: " . mysqli_connect_error();
  }
$tbl_name="forum_question"; // Table name 
$sql="SELECT * FROM $tbl_name ORDER BY id DESC";
// OREDER BY id DESC is order result by descending 
define('id', 0);
define('topic', 1);
define('detail', 2);
define('name', 3);
define('email', 4);
define('datetime', 5);
define('view', 6);
define('reply', 7);
$result=mysqli_query($conn,$sql);
//var_dump($result);
?>
<table width="90%" border="0" align="center" cellpadding="3" cellspacing="1" bgcolor="#CCCCCC">
<tr>
<td width="6%" align="center" bgcolor="#E6E6E6"><strong>#</strong></td>
<td width="53%" align="center" bgcolor="#E6E6E6"><strong>Topic</strong></td>
<td width="15%" align="center" bgcolor="#E6E6E6"><strong>Views</strong></td>
<td width="13%" align="center" bgcolor="#E6E6E6"><strong>Replies</strong></td>
<td width="13%" align="center" bgcolor="#E6E6E6"><strong>Date/Time</strong></td>
</tr>

<?php
//while($rows=mysql_fetch_array($result)){ // Start looping table row 
while ($rows = mysqli_fetch_array($result)) {
	$id=trim($rows[0]);
	$topic=trim($rows[1]);
	$detail=trim($rows[2]);
	$name=trim($rows[3]);
	$name=trim($rows[4]);
	$datetime=trim($rows[5]);
	$view=trim($rows[6]);
	$reply=trim($rows[7]);
	//echo $datetime;
?>
<tr>
<td bgcolor="#FFFFFF"><?php echo $id; ?></td>
<td bgcolor="#FFFFFF"><a href="view_topic.php?id=<?php echo $id; ?>"><?php echo $topic; ?></a><BR></td>
<td align="center" bgcolor="#FFFFFF"><?php echo $view; ?></td>
<td align="center" bgcolor="#FFFFFF"><?php echo $reply; ?></td>
<td align="center" bgcolor="#FFFFFF"><?php echo $datetime; ?></td>
</tr>

<?php
// Exit looping and close connection 
}
//mysqli_close();
?>
<tr>
<td colspan="5" align="right" bgcolor="#E6E6E6"><a href="create_topic.php"><strong>Create New Topic</strong> </a></td>
</tr>
</table>
<?php
//if($logged_in){
   //echo 'Logged in as '.$_SESSION['username'].', <a href="../Login/logout.php">logout</a>';
//}else{
  // echo 'Not logged in.';
//}
?>