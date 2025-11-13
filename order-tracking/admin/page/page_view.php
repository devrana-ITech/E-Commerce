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
$page_sql="select * from page order by page_id DESC";
$page_result=mysqli_query($conn, $page_sql);
while ($page_row=mysqli_fetch_array($page_result)) {
				$pageid=trim($page_row[0]);
				$pagename=trim($page_row[page_name]);
				$pagefn=trim($page_row[page_fn]);
				$pageuser=trim($page_row[page_user]);
				$pageip=trim($page_row[page_ip]);
				$pagecat=trim($page_row[page_cat]);
				$pagefalg=trim($page_row[page_flag]);
?>
<table width="100%" style="border:1px solid #dddddd; font-family: arial; font-size:9pt">
<tr>
<td width="8%" style="border-left:1px solid #dddddd;border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd"><?php echo $pageid; ?></td>
<td width="1%"  style="border-top:0px solid #dddddd">&nbsp;</td>
<td width="20%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd"><?php echo $pagename; ?></td>
<td width="1%">&nbsp;</td>
<td width="33%" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd"><?php echo $pagefn; ?></td>
<td width="1%"  style="border-top:0px solid #dddddd;border-bottom:1px solid #dddddd">&nbsp;</td>
<td width="15%" align="center" style="border-right:1px solid #dddddd;border-top:1px solid #dddddd;border-bottom:1px solid #dddddd;border-left:1px solid #dddddd"><?php echo $pageuser; ?></td>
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
	<a href="?f_action=page_amend&MasterKey=<?php echo $pageid; ?>&page_name=<?php echo $pagename; ?>&page_fn=<?php echo $pagefn; ?>">
	<img src="../../mrrimg/edit.png" height="30px" alt="Amend Data"></a>
	</td>
	<td width="1px">&nbsp;</td>
	<td width="5%"align="center" valign="middle" style="border:1px solid red">
	<a href="?f_action=page_del&MasterKey=<?php echo $pageid; ?>"><img src="../../mrrimg/delete.png" height="30px" alt="Delete Data"></a>
	</td>
	</tr>
	
	</table>

</td>
</tr>
</table>
<?php } ?>