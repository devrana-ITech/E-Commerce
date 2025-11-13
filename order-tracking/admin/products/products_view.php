<table width="100%" style="border:1px solid #dddddd; font-family: arial; font-size:9pt">
<tr>
<td width="8%" style="border-right:1px solid #dddddd">Product ID</td>
<td width="1%">&nbsp;</td>
<td width="35%" align="center" style="border-right:1px solid #dddddd">Product Name</td>
<td width="1%">&nbsp;</td>
<td width="17%" style="border-right:1px solid #dddddd">User</td>
<td width="1%">&nbsp;</td>
<td width="10%" align="center" style="border-right:1px solid #dddddd">IP</td>
<td width="1%">&nbsp;</td>
<td width="40%" align="center">Actions</td>
</tr>
</table>
<?php
$p_sql="select * from products order by p_id DESC";
$p_result=mysqli_query($conn, $p_sql);
while ($p_row=mysqli_fetch_array($p_result)) {
				$pid=trim($p_row[0]);
				$pname=trim($p_row[p_name]);
				$puser=trim($p_row[p_user]);
				$pip=trim($p_row[p_ip]);
				$pcat=trim($p_row[p_cat]);
				$pdes=trim($p_row[p_des]);
?>
<table width="100%" style="border:1px solid #dddddd; font-family: arial; font-size:9pt">
<tr>
<td width="8%" style="border-left:1px solid #dddddd;border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd"><?php echo $pid; ?></td>
<td width="1%"  style="border-top:0px solid #dddddd">&nbsp;</td>
<td width="35%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd"><?php echo $pname; ?></td>
<td width="1%">&nbsp;</td>
<td width="17%" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd"><?php echo $puser; ?></td>
<td width="1%"  style="border-top:0px solid #dddddd;border-bottom:1px solid #dddddd">&nbsp;</td>
<td width="10%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd"><?php echo $pip; ?></td>
<td width="1%" style="border-top:0px solid #dddddd;border-bottom:1px solid #dddddd">&nbsp;</td>
<td width="40%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd">
	<table width="98%">
	<tr>
	<td width="5%"align="center" valign="middle"  style="border:1px solid green">
	<a href="?f_action=products">
	<img src="../../mrrimg/add.png" height="30px" alt="Add New Data"></a>
	</td>
	<td width="1px">&nbsp;</td>
	<td width="5%"align="center" valign="middle"  style="border:1px solid green">
	<a href="?f_action=products_amend&MasterKey=<?php echo $pid; ?>&p_name=<?php echo $pname; ?>&p_cat=<?php echo $pcat; ?>&p_des=<?php echo $pdes; ?>">
	<img src="../../mrrimg/edit.png" height="30px" alt="Amend Data"></a>
	</td>
	<td width="1px">&nbsp;</td>
	<td width="5%"align="center" valign="middle" style="border:1px solid red">
	<a href="?f_action=products_del&MasterKey=<?php echo $pid; ?>"><img src="../../mrrimg/delete.png" height="30px" alt="Delete Data"></a>
	</td>
	</tr>
	
	</table>

</td>
</tr>
</table>
<?php } ?>