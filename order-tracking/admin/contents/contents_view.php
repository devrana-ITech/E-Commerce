<table width="100%" style="border:1px solid #dddddd; font-family: arial; font-size:9pt">
<tr>
<td width="8%" style="border-right:1px solid #dddddd">Page ID</td>
<td width="1%">&nbsp;</td>
<td width="20%" align="center" style="border-right:1px solid #dddddd">Page Name</td>
<td width="1%">&nbsp;</td>
<td width="33%" style="border-right:1px solid #dddddd">Page Full Name</td>
<td width="1%">&nbsp;</td>
<td width="15%" align="center" style="border-right:1px solid #dddddd">User</td>
<td width="1%">&nbsp;</td>
<td width="35%" align="center">Actions</td>
</tr>
</table>
<?php
$c_sql="select * from contents order by c_id DESC";
$c_result=mysqli_query($conn, $c_sql);
while ($c_row=mysqli_fetch_array($c_result)) {
				$cid=trim($c_row[0]);
				$cpname=trim($c_row[c_page_name]);
				$cfn=trim($c_row[c_fn]);
				$cuser=trim($c_row[c_user]);
				$cip=trim($c_row[page_ip]);
				$cflag=trim($c_row[c_flag]);
//$cont_sql="select distinct c_id from contents order by c_id ASC";
//$cont_result=mysqli_query($conn, $cont_sql);
//while ($page_row=mysqli_fetch_array($cont_result)) {
				//$contentsid=trim($cont_row[0]);				
?>
<table width="100%" style="border:1px solid #dddddd; font-family: arial; font-size:9pt">
<tr>
<td width="8%" style="border-left:1px solid #dddddd;border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd"><?php echo $cid; ?></td>
<td width="1%"  style="border-top:0px solid #dddddd">&nbsp;</td>
<td width="20%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd">
	<table width="98%" style="font-family: arial; font-size:9pt"><tr><td style="text-align:justify">
	<?php echo $cpname; ?>
	</td></tr>
	</table>
</td>
<td width="1%">&nbsp;</td>
<td width="33%" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd">
	<table width="98%" style="font-family: arial; font-size:9pt"><tr><td style="text-align:justify">
	<?php echo $cfn; ?>
	</td></tr>
	</table>
</td>
<td width="1%"  style="border-top:0px solid #dddddd;border-bottom:1px solid #dddddd">&nbsp;</td>
<td width="15%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd"><?php echo $cuser; ?></td>
<td width="1%" style="border-top:0px solid #dddddd;border-bottom:1px solid #dddddd">&nbsp;</td>
<td width="35%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd">
	<table width="98%">
	<tr>
	<td width="5%"align="center" valign="middle"  style="border:1px solid green">
	<a href="?f_action=add_new">
	<img src="../../mrrimg/add.png" height="30px" alt="Add New Data"></a>
	</td>
	<td width="1px">&nbsp;</td>
	<td width="5%"align="center" valign="middle"  style="border:1px solid green">
	<a href="?f_action=contents_amend&MasterKey=<?php echo $cid; ?>&page_name=<?php echo $cpname; ?>&page_id=<?php echo $cfn; ?>">
	<img src="../../mrrimg/edit.png" height="30px" alt="Amend Data"></a>
	</td>
	<td width="1px">&nbsp;</td>
	<td width="5%"align="center" valign="middle" style="border:1px solid red">
	<a href="?f_action=contents_del&MasterKey=<?php echo $cid; ?>" onClick="return confirm('are you sure you want to delete??');"><img src="../../mrrimg/delete.png" height="30px" alt="Delete Data"></a>
	</td>
	</tr>
	
	</table>

</td>
</tr>
</table>
<?php 
} 
?>