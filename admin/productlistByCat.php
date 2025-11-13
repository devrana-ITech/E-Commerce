<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>
<?php include('../classes/Product.php');?>
<?php include_once'../helpers/Format.php'; ?>
<?php include_once'../config/db.php'; ?>

<?php 
    $pd = new Product();
    $fm = new Format();;
?>

<?php  
	if(isset($_REQUEST['f_action'])){
		$f_action=$_REQUEST['f_action'];
	}
	if(isset($_REQUEST['proid'])){
		$proid=$_REQUEST['proid'];
	}    
    if(isset($_GET['delpro'])){
    	$id= preg_replace('/[^-a-zA-Z0-9_]/','',$_GET['delpro']);
    	$delPro=$pd->delProById($id);
    }
?>
<?php
if($f_action=='update_9')
{
function GetImageExtension($imagetype)
     {
       if(empty($imagetype)) return false;
       
       switch($imagetype)
       {
           case 'application/doc': return '.doc';
           case 'application/docx': return '.docx';
           case 'application/pdf': return '.pdf';
           case 'application/txt': return '.txt';
           case 'image/gif': return '.gif';
           case 'image/jpeg': return '.jpg';
           case 'image/png': return '.png';
           default: return false;
       }
       
     }

//echo $link;

if (!empty($_FILES["uploadedimage"]["name"])) {
    $file_name=$_FILES["uploadedimage"]["name"];
    $temp_name=$_FILES["uploadedimage"]["tmp_name"];
    $imgtype=$_FILES["uploadedimage"]["type"];
    $ext= GetImageExtension($imgtype);
    $imagename=date("dmY").time().$ext;
    $target_path = "uploads/".$imagename;
if(move_uploaded_file($temp_name, $target_path)) {
$sql = "update tbl_product set image1='$target_path' where productId=$proid";	
$retval=mysqli_query($conn,$sql);
//var_dump($sql);
//exit;
if(! $retval )
{
  die('Could not enter data: ' . mysqli_error());
}else{
echo " <script> window.location='?f_action=add_more&proid=$proid' </script> ";
echo'success';
}
}
}	
}	
?>
<?php
if($f_action=='update_10')
{
function GetImageExtension($imagetype)
     {
       if(empty($imagetype)) return false;
       
       switch($imagetype)
       {
           case 'application/doc': return '.doc';
           case 'application/docx': return '.docx';
           case 'application/pdf': return '.pdf';
           case 'application/txt': return '.txt';
           case 'image/gif': return '.gif';
           case 'image/jpeg': return '.jpg';
           case 'image/png': return '.png';
           default: return false;
       }
       
     }

//echo $link;

if (!empty($_FILES["uploadedimage"]["name"])) {
    $file_name=$_FILES["uploadedimage"]["name"];
    $temp_name=$_FILES["uploadedimage"]["tmp_name"];
    $imgtype=$_FILES["uploadedimage"]["type"];
    $ext= GetImageExtension($imgtype);
    $imagename=date("dmY").time().$ext;
    $target_path = "uploads/".$imagename;
if(move_uploaded_file($temp_name, $target_path)) {
$sql = "update tbl_product
	set 
	image2='$target_path'
	where productId=$proid";	
$retval=mysqli_query($conn,$sql);

if(! $retval )
{
  die('Could not enter data: ' . mysqli_error());
}else{
echo " <script> window.location='?f_action=add_more&proid=$proid' </script> ";
echo'success';
}
}
}	
}	
?>
<?php
if($f_action=='update_11')
{
function GetImageExtension($imagetype)
     {
       if(empty($imagetype)) return false;
       
       switch($imagetype)
       {
           case 'application/doc': return '.doc';
           case 'application/docx': return '.docx';
           case 'application/pdf': return '.pdf';
           case 'application/txt': return '.txt';
           case 'image/gif': return '.gif';
           case 'image/jpeg': return '.jpg';
           case 'image/png': return '.png';
           default: return false;
       }
       
     }

//echo $link;

if (!empty($_FILES["uploadedimage"]["name"])) {
    $file_name=$_FILES["uploadedimage"]["name"];
    $temp_name=$_FILES["uploadedimage"]["tmp_name"];
    $imgtype=$_FILES["uploadedimage"]["type"];
    $ext= GetImageExtension($imgtype);
    $imagename=date("dmY").time().$ext;
    $target_path = "uploads/".$imagename;
if(move_uploaded_file($temp_name, $target_path)) {
$sql = "update tbl_product
	set 
	image3='$target_path'
	where productId=$proid";	
$retval=mysqli_query($conn,$sql);

if(! $retval )
{
  die('Could not enter data: ' . mysqli_error());
}else{
echo " <script> window.location='?f_action=add_more&proid=$proid' </script> ";
echo'success';
}
}
}	
}	
?>
<?php
if($f_action=='update_12')
{
function GetImageExtension($imagetype)
     {
       if(empty($imagetype)) return false;
       
       switch($imagetype)
       {
           case 'application/doc': return '.doc';
           case 'application/docx': return '.docx';
           case 'application/pdf': return '.pdf';
           case 'application/txt': return '.txt';
           case 'image/gif': return '.gif';
           case 'image/jpeg': return '.jpg';
           case 'image/png': return '.png';
           default: return false;
       }
       
     }

//echo $link;

if (!empty($_FILES["uploadedimage"]["name"])) {
    $file_name=$_FILES["uploadedimage"]["name"];
    $temp_name=$_FILES["uploadedimage"]["tmp_name"];
    $imgtype=$_FILES["uploadedimage"]["type"];
    $ext= GetImageExtension($imgtype);
    $imagename=date("dmY").time().$ext;
    $target_path = "uploads/".$imagename;
if(move_uploaded_file($temp_name, $target_path)) {
$sql = "update tbl_product
	set 
	image4='$target_path'
	where productId=$proid";	
$retval=mysqli_query($conn,$sql);

if(! $retval )
{
  die('Could not enter data: ' . mysqli_error());
}else{
echo " <script> window.location='?f_action=add_more&proid=$proid' </script> ";
echo'success';
}
}
}	
}	
?>
<?php
if($f_action=='update_13')
{
function GetImageExtension($imagetype)
     {
       if(empty($imagetype)) return false;
       
       switch($imagetype)
       {
           case 'application/doc': return '.doc';
           case 'application/docx': return '.docx';
           case 'application/pdf': return '.pdf';
           case 'application/txt': return '.txt';
           case 'image/gif': return '.gif';
           case 'image/jpeg': return '.jpg';
           case 'image/png': return '.png';
           default: return false;
       }
       
     }

//echo $link;

if (!empty($_FILES["uploadedimage"]["name"])) {
    $file_name=$_FILES["uploadedimage"]["name"];
    $temp_name=$_FILES["uploadedimage"]["tmp_name"];
    $imgtype=$_FILES["uploadedimage"]["type"];
    $ext= GetImageExtension($imgtype);
    $imagename=date("dmY").time().$ext;
    $target_path = "uploads/".$imagename;
if(move_uploaded_file($temp_name, $target_path)) {
$sql = "update tbl_product
	set 
	image5='$target_path'
	where productId=$proid";	
$retval=mysqli_query($conn,$sql);

if(! $retval )
{
  die('Could not enter data: ' . mysqli_error());
}else{
echo " <script> window.location='?f_action=add_more&proid=$proid' </script> ";
echo'success';
}
}
}	
}	
?>
<div class="grid_10">
    <div class="box round first grid">
        <h2>Products List</h2>
        <div class="block"> 
        <?php			
			if($f_action=='add_more'){
		?>
		<table style="border:0px solid #ddd; width:50%;">
			<tr><td height="10px"></td></tr>
			<tr><td width="10px">&nbsp;</td><td valign="middle" style="text-align:center">
				<table style="border:1px solid #ddd; width:70%">
				<tr>
					<td valign="top">
					<?php	
						print"<form name='pic' enctype='multipart/form-data' method='post' action=''>";
						echo'<input type="hidden" name="f_action" value="update_9">';
						print '<input type="hidden" name="proid" value="'.$proid.'" class="new_tinput">';
						echo'<input type="hidden" name="MAX_FILE_SIZE" value="10000000"><!--10mb file limit-->';
						echo'<input name="uploadedimage" type="file" ></td>';
						echo'<td><input type="submit" name="submit" value="SAVE PICTURE" class="blue_form_button">';
						echo'</form>';
					?>
					</td>
					<td>
					<?php
						$sql="select image1 from tbl_product where ProductId='$proid'";
						$res=mysqli_query($conn,$sql);
						$row=mysqli_fetch_array($res);						
					?>
					<td>&nbsp;</td>
					<td valign="middle" style="border-left:1px solid #ddd; text-align:center"><img src="<?php echo $row['image1']; ?>" height="55px" width="50px"></td>
					</td>
				</tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr><td colspan="5" style="border-bottom:1px solid #ddd"></td></tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr>
					<td valign="top">
					<?php	
						print"<form name='pic' enctype='multipart/form-data' method='post' action=''>";
						echo'<input type="hidden" name="f_action" value="update_10">';
						print '<input type="hidden" name="proid" value="'.$proid.'" class="new_tinput">';
						echo'<input type="hidden" name="MAX_FILE_SIZE" value="10000000"><!--10mb file limit-->';
						echo'<input name="uploadedimage" type="file" ></td>';
						echo'<td><input type="submit" name="submit" value="SAVE PICTURE" class="blue_form_button">';
						echo'</form>';
					?>
					</td>
					<td>
					<?php
						$sql_2="select image2 from tbl_product where ProductId='$proid'";
						$res_2=mysqli_query($conn,$sql_2);
						$row_2=mysqli_fetch_array($res_2);						
					?>
					<td>&nbsp;</td>
					<td valign="middle" style="border-left:1px solid #ddd; text-align:center">
						<img src="<?php if ($row_2['image2']==''){}else{ echo $row_2['image2']; } ?>" height="55px" width="50px"></td>
					</td>
				</tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr><td colspan="5" style="border-bottom:1px solid #ddd"></td></tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr>
					<td valign="top">
					<?php	
						print"<form name='pic' enctype='multipart/form-data' method='post' action=''>";
						echo'<input type="hidden" name="f_action" value="update_11">';
						print '<input type="hidden" name="proid" value="'.$proid.'" class="new_tinput">';
						echo'<input type="hidden" name="MAX_FILE_SIZE" value="10000000"><!--10mb file limit-->';
						echo'<input name="uploadedimage" type="file" ></td>';
						echo'<td><input type="submit" name="submit" value="SAVE PICTURE" class="blue_form_button">';
						echo'</form>';
					?>
					</td>
					<td>
					<?php
						$sql_3="select image3 from tbl_product where ProductId='$proid'";
						$res_3=mysqli_query($conn,$sql_3);
						$row_3=mysqli_fetch_array($res_3);						
					?>
					<td>&nbsp;</td>
					<td valign="middle" style="border-left:1px solid #ddd; text-align:center">
						<img src="<?php if ($row_3['image3']==''){}else{ echo $row_3['image3']; } ?>" height="55px" width="50px"></td>
					</td>
				</tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr><td colspan="5" style="border-bottom:1px solid #ddd"></td></tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr>
					<td valign="top">
					<?php	
						print"<form name='pic' enctype='multipart/form-data' method='post' action=''>";
						echo'<input type="hidden" name="f_action" value="update_12">';
						print '<input type="hidden" name="proid" value="'.$proid.'" class="new_tinput">';
						echo'<input type="hidden" name="MAX_FILE_SIZE" value="10000000"><!--10mb file limit-->';
						echo'<input name="uploadedimage" type="file" ></td>';
						echo'<td><input type="submit" name="submit" value="SAVE PICTURE" class="blue_form_button">';
						echo'</form>';
					?>
					</td>
					<td>
					<?php
						$sql_4="select image4 from tbl_product where ProductId='$proid'";
						$res_4=mysqli_query($conn,$sql_4);
						$row_4=mysqli_fetch_array($res_4);						
					?>
					<td>&nbsp;</td>
					<td valign="middle" style="border-left:1px solid #ddd; text-align:center">
						<img src="<?php if ($row_4['image4']==''){}else{ echo $row_4['image4']; } ?>" height="55px" width="50px"></td>
					</td>
				</tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr><td colspan="5" style="border-bottom:1px solid #ddd"></td></tr>
				<tr><td colspan="5" style="border-bottom:0px solid #ddd; height:4px"></td></tr>
				<tr>
					<td valign="top">
					<?php	
						print"<form name='pic' enctype='multipart/form-data' method='post' action=''>";
						echo'<input type="hidden" name="f_action" value="update_13">';
						print '<input type="hidden" name="proid" value="'.$proid.'" class="new_tinput">';
						echo'<input type="hidden" name="MAX_FILE_SIZE" value="10000000"><!--10mb file limit-->';
						echo'<input name="uploadedimage" type="file" ></td>';
						echo'<td><input type="submit" name="submit" value="SAVE PICTURE" class="blue_form_button">';
						echo'</form>';
					?>
					</td>
					<td>
					<?php
						$sql_5="select image5 from tbl_product where ProductId='$proid'";
						$res_5=mysqli_query($conn,$sql_5);
						$row_5=mysqli_fetch_array($res_5);						
					?>
					<td>&nbsp;</td>
					<td valign="middle" style="border-left:1px solid #ddd; text-align:center">
						<img src="<?php if ($row_5['image5']==''){}else{ echo $row_5['image5']; } ?>" height="55px" width="50px"></td>
					</td>
				</tr>
			</table>
		</td>
		</tr>
		</table>
				
		<?php
			}
		?>

        <?php
        	if(isset($delPro)){
            		echo $delPro;
           	}
        ?>  
            <table class="data display datatable" id="example">
			<thead>
				<tr>
					<th>Sl No</th>
					<th>Product Name</th>
					<th>Category</th>
					<th>Brand</th>					
					<th>Price</th>
					<th>Image</th>
					<th>Action</th>
					<th>Type</th>					
				</tr>
			</thead>
			<tbody>
				<?php
					$getProduct = $pd ->getAllProductByCat();
						if($getProduct){
							$i = 0;
								while($result= $getProduct->fetch_assoc()){
							$i++							
				?>
				<tr class="odd gradeX">
					<td><?php echo $i; ?></td>
					<td><?php echo $fm->textShorten($result['productName'], 25); ?></td>
					<td><?php echo $result['catName']; ?></td>
					<td><?php echo $result['brandName']; ?></td>
					<!--
					<td><?php echo $fm->textShorten($result['body'], 40); ?></td>
					-->
					<td>Tk. <?php echo $result['price']; ?></td>
					<td><img src="<?php echo $result['image']; ?>" height="40px"></td>
					
					<td>
						<a href="?f_action=add_more&proid=<?php echo $result['productId']?>">Add More Pic</a> ||
						<a href="productedit.php?proid=<?php echo $result['productId']?>">Edit</a> || 
						<a onclick="return confirm('Are you sure to delete it?')" href="?delpro=<?php echo $result['productId']?>">Delete</a>
					</td>
					<td class="center">
						<?php
							if($result['type']=='0'){
								echo'Featured';
							} else{
								echo'General';
							}

					 	?>					 	
					 </td>
				</tr>
				<?php }} ?>
			</tbody>
		</table>

       </div>
    </div>
</div>

<script type="text/javascript">
    $(document).ready(function () {
        setupLeftMenu();
        $('.datatable').dataTable();
		setSidebarHeight();
    });
</script>
<?php include 'inc/footer.php';?>
