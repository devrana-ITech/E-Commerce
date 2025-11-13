<?php
//created by Md. Masud Ali Reza Copyright © 2018.
session_start();
require('../../config/db.php');
require("../admin_validation.php");
include("../../config/config.php");
$contents_name="administration/index.php";
$contents_title=$contents_title;
$contents_desc=$contents_desc;
$location="administration_index";
$clock_speed=0;
$login_session=$_SESSION['username'];
$login_session1=$_SESSION['userid'];
$ip=$_SERVER['REMOTE_ADDR'];
if(isset($_REQUEST['f_action'])){
		$f_action=$_REQUEST['f_action'];
}
if(isset($_REQUEST['c_contents'])){
		$c_contents=$_REQUEST['c_contents'];
}
if(isset($_REQUEST['c_page_name'])){
		$c_page_name=$_REQUEST['c_page_name'];
}
if(isset($_REQUEST['page_id'])){
		$page_id=$_REQUEST['page_id'];
}
if(isset($_REQUEST['page_fn'])){
		$page_fn=$_REQUEST['page_fn'];
}
if(isset($_REQUEST['action'])){
	$action=$_REQUEST['action'];
}
if(isset($_REQUEST['MasterKey'])){
	$MasterKey=$_REQUEST['MasterKey'];
}
echo '<link rel="stylesheet" href="../css/text.css" />';
echo '<link rel="stylesheet" href="../css/table.css" />';
echo '<link rel="stylesheet" href="../xhtml/xhtml.php" />';
//print'<link rel="icon" href="http://www.primeuniversity.edu.bd/070513/masimg/favico.ico">';
?>

<?php
print '<center>';
print "<table width='87%' border='0' cellspacing='0' cellpadding='0' style='border-left:0px solid #BE1035; border-right:0px solid #BE1035;'>";
print'<tr>';	
print'<td width="100%" align="center">';

print "<table width='86.3%' border='0' cellspacing='0' cellpadding='0' height='30px'>";
print'<tr>';
print'<td bgcolor="#4668A8" align="left" height="30px" valign="middle" class="arial_ffffff_11px">';
print('&nbsp;');print'<font color="#fff">';
print('<b><font size="2">ADMINISTRATION HOME contents OF ASTL</font></b>');echo'</font>';
echo'</td>';
echo'</tr>';
echo'</table>';


print '<table width="85%" border="0" cellspacing="0" cellpadding="0" style="border:1px solid #CDD3EB;background-color:#ffffff; text-align:center; vertical-align:middle;color:#fff; border:0px solid #fff;font-weight:bold; font-size:13pt; font-family:kreon">';
echo'<tr>';
echo'<td class="form_container_td_1_1">';	
	print "<table width='100%' bgcolor='#CDD3EB' border='0' cellspacing='0' cellpadding='0'>";
	//administration user
	echo'<tr>';
	echo '<td valign="top" align="center" width="20%">';
		echo'<table cellspacing="0" cellpadding="0" width="95%" bgcolor="#DEE4FD">';
		echo'<tr><td height="7px"></td></tr>';
		echo'<tr><td height="7px"></td></tr>';
		echo'<tr><td align="left" valign="top">';
		print('&nbsp;ADMINISTRATOR :');echo'&nbsp;&nbsp;';
		//print('');echo $admin_user_firstname;echo ' ';echo $admin_user_lastname;echo'</font>';
		print('');echo $flname;echo'</font>';
		echo'&nbsp;&nbsp;<br>';
		if(isset($_SESSION['SESS_LOGGEDIN']))
		{
			echo "&nbsp;</strong><a href='" . $baseref. "logout.php'>logout</a>&nbsp;|&nbsp;<a href='../administration'>admin</a>";
			//echo "Logged in as <strong>" . $_SESSION['SESS_USERNAME']. "</strong><a href='" . $baseref. "logout.php'>logout</a>&nbsp;|&nbsp;<a href='../administration'>admin</a>&nbsp;|&nbsp;<a href='http://www.ptequestions.org/'>home contents</a>";
		}
		else
		{
			//echo "<a href='". $baseref . "login.php'>Login</a>";
			//header("Location: " . $loginref);
			echo " <script> window.location=' . $baseref. login.php' </script> ";
		}
		
		echo'</td>';
		echo'</tr>';
		//echo"<tr><td align='left'><a href='../administration'>admin</a></td></tr>";
		echo'</table>';
	echo'</td>';
	echo'</tr>';
//convocation tab end
echo'</table>';
?>
<br>
<?php
    switch($f_action){
	case"":
?>
<table width="100%" border="0" cellspacing="3" cellpadding="3" style="border-radius:5px; font-family: book antiqua; font-size:10pt; border:1px solid #EEF0F2;">
<tr bgcolor="#4668A8">
<td width="25%" height="25px" align="center" valign="middle" style="border-right:1px solid #EEF0F2;border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF"><font color="white">Name</font></td>
<td width="25%" height="25px" align="center" valign="middle" style="border-right:1px solid #EEF0F2;border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF"><font color="white">Adreess</font></td>
<td width="25%" height="25px" align="center" valign="middle" style="border-right:1px solid #EEF0F2;border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF"><font color="white">Email</font></td>
<td width="25%" height="25px" align="center" valign="middle" style="border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF"><font color="white">Date & Status</font></td>
</tr>
<?php 
$query="select * from user where flag='0' OR flag='1' OR flag='2'";
define('id', 0);
define('name', 1);
//define('email',1);
define('phone', 3);
define('question', 4);
define('question_1', 5);
define('subject', 6);
define('destination', 7);
define('ip', 8);
define('flag', 9);
define('udate', 10);
$result=mysqli_query($conn,$query);
while ($row=mysqli_fetch_array($result)) {
		$uid=trim($row[0]);
		$name=trim($row[1]);
		$email =trim($row[2]);
		$ph =trim($row[3]);
		$q1 =trim($row[4]);
		$country =trim($row[5]);
		$add =trim($row[6]);
		$ip =trim($row[8]);
		$flag =trim($row[9]);
		$des =trim($row[7]);
		$udate =trim($row[10]);
		//$admin_user_security = mysql_real_escape_string($_POST['admin_user_security']);
	//echo $uid;
?>
<tr>
<td width="25%" align="center" style="border-right:1px solid #EEF0F2;border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF">
<table width="95%" style="border-right:0px solid #EEF0F2;border-bottom:0px solid #EEF0F2; font-family:book antiqua;" bgcolor="#CFCFCF">
<tr><td align="left">
<a href="" title="<?php echo $name; ?>:&#10;&#13; 
<?php echo $country; ?>&#10;&#13;
<?php echo $ph; ?>&#10;&#13;
<?php echo $q1; ?>&#10;&#13;
<?php echo $add; ?>"><?php echo $name; ?></a>
</td>
</tr>
</table>
</td>
<td width="25%" align="center" valign="middle" style="border-right:1px solid #EEF0F2;border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF">
	<table width="95%">
	<tr><td style="text-align:left; font-family:book antiqua; font-size:10px"><?php echo $add; echo','; echo $country; ?></td></tr>
	</table>
</td>
<td width="25%" align="left" style="border-right:1px solid #EEF0F2;border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF">&nbsp;<?php echo $email; ?></td>
<td width="25%" align="center" style="border-bottom:1px solid #EEF0F2" bgcolor="#CFCFCF"><?php echo $udate; ?>&nbsp;
<?php if ($flag=='0' || $flag=='2'){ ?>
<a href="?f_action=active&MasterKey=<?php echo $uid; ?>">Active Now</a>
<?php }else if ($flag=='1') {?>
<a href="?f_action=block&MasterKey=<?php echo $uid; ?>">Block User</a>&nbsp<a href="?f_action=del&MasterKey=<?php echo $uid; ?>"><font color="red">Delete User<font></a>
<?php }else if (f_action=='2'){?>
<a href="?f_action=unblock&MasterKey=<?php echo $uid; ?>">Unblock User</a>&nbsp<a href="?f_action=del&MasterKey=<?php echo $uid; ?>"><font color="red">Delete User<font></a>
<?php } ?>
</td>
</tr>
<?php } ?>
</table>

<?php
break;
case "active":
?>
<?php
$query_1="select * from user where id=$MasterKey";
$result_1=mysqli_query($conn,$query_1);
while ($row_1=mysqli_fetch_array($result_1)) {
		$uid_1=trim($row_1[0]);
		$name_1=trim($row_1[1]);
		$email_1 =trim($row_1[2]);
		$flag_1 =trim($row_1[9]);
		$udate_1 =trim($row_1[10]);
}
$update="update user
		set flag='1'
		where id='$MasterKey'";
	$result_up=mysqli_query($conn,$update);
	if($result_up)
	{
		//mail Sending start
		$member_account_email=$email_1;
		$member_account_email1=$email_1;
		$member_account_email_body="";
		$member_account_email_subject="";
		$member_account_email_header="";

		$accounts_email="webmaster@myenglishguru.org";
		$accounts_email_BCC="masud_al@yahoo.com";
		$to  =  $member_account_email. ', '; // note the comma
		
		//$to .= 'wez@example.com';

		// subject
		$subject = 'Your User Name Password';

		// message
		$randnum = rand(1111111111,9999999999); 
		$message = '		
		<html>
		<head>
  		<title>Confirmation of Registration Completion</title>
		</head>
		<body>
  		<p>Thank you <b>'.$sname.'</b></p>
  		<table>
    		<tr><td>
      		<p align="justify">You have successfully Completed your all steps for registration. <font color="red">
			Your User Name is :<b>'.$email_1.'</b> and your Password is: <b>'.$randnum.'</b> Now Login here: <a href="http://headwayconsultants.org/pte/login.php">http://headwayconsultants.org/pte/login.php</a></font><br>PTE REAL QUESTIONS
      		</p>
			</td>
    		</tr>   
  		</table>
		</body>
		</html>
		';
		$accounts_email='masud_al@yahoo.com';
		// To send HTML mail, the Content-type header must be set
		$headers  = 'MIME-Version: 1.0' . "\r\n";
		$headers .= 'Content-type: text/html; charset=iso-8859-1' . "\r\n";

		// Additional headers
		$headers .= 'To: "'.$email.'"' . "\r\n";
		$headers .= 'From: webmaster@myenglishguru.org' . "\r\n";
		$headers .= 'Bcc: "'.$accounts_email.'"' . "\r\n";

		// Mail it
		mail($to, $subject, $message, $headers);
		//mail sending end/
		// UPDATE LOGIN TABLE
		$insert="insert into logins (customer_id,username, password, fln, security)
		values('$uid_1','$email_1','$randnum','$name_1','2')";
		$result_insert=mysqli_query($conn,$insert);
		//END OF UPDATE LOGIN TABLE
	//var_dump($insert);
			echo " <script> window.location='".$baseref."admin/user_list' </script> ";
	}
	//var_dump($insert);
?>

<?php

?>
<?php
break;
case"block":
?>
<?php
	$update="update user
		set flag='2'
		where id='$MasterKey'";
	$result_up=mysqli_query($conn,$update);
	if($result_up)
	{
			echo " <script> window.location='".$baseref."admin/user_list' </script> ";
	}
	
?>
<?php
break;
case"find_page_name":
?>
<form name="find_page_name" action="" method="post">
<input type="hidden" name="f_action" value="add_new">
<table width="100%" style="border:1px solid #dddddd">
<tr><td height="15px"></td></tr>
<tr><td align="center">
<select name="c_page_name" style="width:200px">
<?php
$page_sql="select distinct page_name from page order by page_name ASC";
$page_res=mysqli_query($conn, $page_sql);
while ($page_row=mysqli_fetch_array($page_res)) {
	$pagename=trim($page_row[0]);
	echo'<option name=".$pagename.">'.$pagename.'</option>';
}
?>
</selcet>
</td></tr> 
<tr><td align="center"><input type="submit" name="next" value=" Next " placeholder="Save Now!" style="width:200px"></td></tr> 
<tr><td height="15px"></td></tr>
</table>
</form>

<?php
break;
case"add_new":
?>
<?php
if ($action=='mrr'){
	echo '<font color="green" size="3"><b>contents added successfully!!!</b></font>';
}
?>
<form name="find_page_name" action="" method="post" enctype="multipart/form-data">
<input type="hidden" name="f_action" value="contents_save">
<table width="100%" style="border:1px solid #dddddd">
<tr><td height="15px"></td></tr>
<tr><td align="left">
<select name="c_page_name" style="width:200px">
<?php
$page_sql="select distinct page_name, page_id, page_fn from page where page_name='$c_page_name' order by page_name ASC";
$page_res=mysqli_query($conn, $page_sql);
while ($page_row=mysqli_fetch_array($page_res)) {
				$pagename=trim($page_row[0]);
				$pageid=trim($page_row[1]);
				$pagefn=trim($page_row[2]);
				$pagename=trim($page_row[0]);
				echo'<option name=".$pagename.">'.$pagename.'</option>';
}
?>
</selcet>
<input type="text" name="page_id" value="<?php echo $pageid; ?>">
<input type="text" name="page_fn" value="<?php echo $pagefn; ?>">
</td></tr> 



		<!--new text editor-->
		<script type="text/javascript" src="masjs/nicEdit-latest_mas.js"></script>
		<script type="text/javascript">
		//<![CDATA[
		bkLib.onDomLoaded(function() {
        new nicEditor({maxHeight : 200}).panelInstance('area');
        new nicEditor({fullPanel : true,maxHeight : 200}).panelInstance('area1');
		});
		//]]>
		</script>
		<script type="text/javascript">
		var nameArray = null;
		</script>
		<!-- end new text editor -->
 
<tr><td align="center">
<textarea name="c_contents"  id="area" style="width:100%;height:200px;text-align:left" onFocus="if (this.value == ' ') this.value = '';" onBlur="if (this.value == '') this.value = '';" ><?php echo $notice_description; ?></textarea>

</td></tr>
<tr><td align="center"><input type="submit" name="Save" placeholder="Save Now!" style="width:200px"></td></tr> 
<tr><td height="15px"></td></tr>
</table>
</form>

<?php
break;
case"contents_amend":
?>
<?php
if ($action=='mrr'){
	echo '<font color="green" size="3"><b>Contents edited successfully!!!</b></font>';
}
$sql_select="select * from contents where c_id=$MasterKey";
$result_select=mysqli_query($conn,$sql_select);
?>
<form name="contents_amend" action="" method="post" enctype="multipart/form-data">
<input type="hidden" name="f_action" value="contents_amend_save">
<table width="100%" style="border:1px solid #dddddd">
<tr><td height="15px"></td></tr>
<!--new text editor-->
		<script type="text/javascript" src="masjs/nicEdit-latest_mas.js"></script>
		<script type="text/javascript">
		//<![CDATA[
		bkLib.onDomLoaded(function() {
        new nicEditor({maxHeight : 200}).panelInstance('area');
        new nicEditor({fullPanel : true,maxHeight : 200}).panelInstance('area1');
		});
		//]]>
		</script>
		<script type="text/javascript">
		var nameArray = null;
		</script>
		<!-- end new text editor -->
<tr><td align="center">
<?php
while ($row_select=mysqli_fetch_array($result_select)) {
				$contentsname=trim($row_select[c_contents]);
?>
<textarea name="c_contents"  id="area" style="width:100%;height:350px;text-align:left" onFocus="if (this.value == ' ') this.value = '';" onBlur="if (this.value == '') this.value = '';" ><?php echo $contentsname; ?></textarea>
<?php } ?>
</td></tr>
<tr><td align="center"><input type="submit" name="Save" placeholder="Amend Now!" style="width:200px"></td></tr> 
<tr><td height="15px"></td></tr>
</table>
</form>

<?php
break;
case"contents_save":

$sql="INSERT into contents (c_page_id,c_page_name,c_fn,c_contents, c_user,c_ip,c_date,c_flag) VALUES ('$page_id','$c_page_name','$page_fn','$c_contents','$flname','$ip',curdate(),'0')";
//mysql_query("INSERT INTO gravator VALUES ('', '$path')");
$result=mysqli_query($conn,$sql);
if($result){
	echo " <script> window.location='?f_action=add_new&action=mrr' </script> ";
}else{
	echo '<font color="black">Something is going wrong, please talk to administrator';
}

//var_dump($sql);
?>

<?php
break;
case"contents_amendvvv":
?>
<?php
if ($action=='mrr'){
	echo '<font color="green" size="3"><b>Contents uploaded successfully!!!</b></font>';
}else if ($action=='mrr_del'){
	echo '<font color="red" size="3"><b>Contents deleted successfully!!!</b></font>';
}

$sql_select="select * from contents where c_id=$MasterKey";
$result_select=mysqli_query($conn,$sql_select);
while ($row_select=mysqli_fetch_array($result_select)) {
				$id=trim($row_select[0]);
				$contentsname=trim($row_select[c_name]);
				$contentsfn=trim($row_select[c_fn]);

?>
<table width="100%" style="border:1px solid #dddddd"><tr><td align="center">
	<table width="98%" style="font-family:kreon; font-size:9pt">
	<tr>
	<td width="50%" bgcolor="#dddddd">&nbsp;<?php echo $contentsname; ?></td>
	<td width="1px">&nbsp;</td>
	<td width="39%" bgcolor="#ebebeb">&nbsp;<?php echo $contentsfn; ?></td>
	<td width="1px">&nbsp;</td>	
	<td width="5%"align="center" valign="middle"><a href="?f_action=contents_amend&MasterKey=<?php echo $id; ?>&contents_name=<?php echo $pname; ?>&contents_fn=<?php echo $contentsfn; ?>"><img src="../../mrrimg/edit.png" height="30px"></a></td>
	<td width="1px">&nbsp;</td>
	<td width="5%"align="center" valign="middle"><a href="?f_action=contents_del&MasterKey=<?php echo $id; ?>"><img src="../../mrrimg/del.png" height="30px"></a></td>
	</tr>
	<tr><td colspan="6" bgcolor="#ededed" height="1px"></td></tr>
	</table>
</td></tr>
</table>
<?php
}
?>
<?php
break;
case"contents_amend_save":
?>
<?php
	$update_amd="update contents
		set c_contents='$c_contents',
		c_user='$flname'
		where c_id='$MasterKey'";
	$result_amd=mysqli_query($conn,$update_amd);
	if($result_amd)
	{
			echo " <script> window.location='?action=mrr&f_action=contents_amend&MasterKey=$MasterKey' </script> ";
	}
	//var_dump($update_amd);
?>

<?php
break;
case"contents_del":
$query_del="delete from contents where c_id=$MasterKey";
$result_del=mysqli_query($conn,$query_del);

if($result_del){
	echo " <script> window.location='?action=mrr_del&f_action=contents_amend' </script> ";
}
?>

<?php
break;
}
?>
<?php
	include ('contents_view.php');
?>
<?php
print "<table width='100%' border='0' cellspacing='0' cellpadding='0'>";
echo'<tr><td height="15px"></td></tr>';
print'<tr>';
print'<td bgcolor=#4668A8 align=left height="22px" valign="middle" width="100%" style="font-family:Lucida Sans Unicode,Arial,Helvetica,Bitstream Vera Sans,sans-serif;color:#ffffff;font-size:10pt;">';
	echo'<a href="../../logout.php">';print('&nbsp;');print('<font color="white">LOGOUT</font>');echo'</a>';
	print('&nbsp;');print('&nbsp;');	
	echo'<a href="../">';
	print('&nbsp;');
	print('<font color="white">ADMIN</font>');
	echo'</a>';
	print('&nbsp;');print('&nbsp;');
	
echo'</td>';
echo'</tr>';
echo'</table>';
?>

