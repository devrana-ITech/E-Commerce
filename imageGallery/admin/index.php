<?php
include("../../path.php");
if(isset($_COOKIE['admin_user_session'])){
	$admin_account_session=$_COOKIE['admin_user_session'];
	$admin_user_session=$_COOKIE['admin_user_session'];
}
if(isset($_REQUEST['title'])){
	$title=$_REQUEST['title'];
}
if(isset($_REQUEST['category'])){
	$category=$_REQUEST['category'];
}
if(isset($_REQUEST['price'])){
	$price=$_REQUEST['price'];
}
if(isset($_REQUEST['fabrics'])){
	$fabrics=$_REQUEST['fabrics'];
}
if(isset($_REQUEST['size'])){
	$size=$_REQUEST['size'];
}
if(isset($_REQUEST['detail'])){
	$detail=$_REQUEST['detail'];
}
if(isset($_REQUEST['brand'])){
	$brand=$_REQUEST['brand'];
}
if(isset($_REQUEST['age_group'])){
	$age_group=$_REQUEST['age_group'];
}
if(isset($_REQUEST['age'])){
	$age=$_REQUEST['age'];
}
if(isset($_REQUEST['age'])){
	$age=$_REQUEST['age'];
}
if(isset($_REQUEST['delivery_charge'])){
	$delivery_charge=$_REQUEST['delivery_charge'];
}
if(isset($_REQUEST['cash_method'])){
	$cash_method=$_REQUEST['cash_method'];
}
if(isset($_REQUEST['delivery_area'])){
	$delivery_area=$_REQUEST['delivery_area'];
}
if(isset($_REQUEST['delivery_time'])){
	$delivery_time=$_REQUEST['delivery_time'];
}
if(isset($_REQUEST['product_color'])){
	$product_color=$_REQUEST['product_color'];
}
if(isset($_REQUEST['s1'])){
	$s1=$_REQUEST['s1'];
}
if(isset($_REQUEST['s2'])){
	$s2=$_REQUEST['s2'];
}
if(isset($_REQUEST['s3'])){
	$s3=$_REQUEST['s3'];
}
if(isset($_REQUEST['s4'])){
	$s4=$_REQUEST['s4'];
}
if(isset($_REQUEST['s5'])){
	$s5=$_REQUEST['s5'];
}
if(isset($_REQUEST['s6'])){
	$s6=$_REQUEST['s6'];
}
if(isset($_REQUEST['s7'])){
	$s7=$_REQUEST['s7'];
}
if(isset($_REQUEST['s8'])){
	$s8=$_REQUEST['s4'];
}
if(isset($_REQUEST['s9'])){
	$s9=$_REQUEST['s9'];
}
if(isset($_REQUEST['s10'])){
	$s10=$_REQUEST['s10'];
}
if(isset($_REQUEST['quantity'])){
	$quantity=$_REQUEST['quantity'];
}
error_reporting(0);
if(isset($_POST['submit']))
{
	$target = "../uploads/"; 
	$allowedExts = array("jpg", "jpeg");
	$extension = end(explode(".", $_FILES["file_upload"]["name"]));
	$target = $target . basename( $_FILES['file_upload']['name']);
	$date = date("Y-m-d H:i:s");

	//Function to generate image thumbnails
	function make_thumb($src, $dest, $desired_width) {

		/* read the source image */
		$source_image = imagecreatefromjpeg($src);
		$width = imagesx($source_image);
		$height = imagesy($source_image);
	
		/* find the "desired height" of this thumbnail, relative to the desired width  */
		$desired_height = floor($height * ($desired_width / $width));
	
		/* create a new, "virtual" image */
		$virtual_image = imagecreatetruecolor($desired_width, $desired_height);
	
		/* copy source image at a resized size */
		imagecopyresampled($virtual_image, $source_image, 0, 0, 0, 0, $desired_width, $desired_height, $width, $height);
	
		/* create the physical thumbnail image to its destination with 100% quality*/
		imagejpeg($virtual_image, $dest,100);
	}

	//create a mysql connection
	$dbhost							= "127.0.0.1";
	$dbuser							= "root";
	$dbpass							= "";
	$dbname							= "gallery";

	$conn = mysql_connect($dbhost, $dbuser, $dbpass) or die ("Error connecting to database");
	mysql_select_db($dbname) or die ("Error selecting the database");

	//check for allowed extensions
	if ((($_FILES["file_upload"]["type"] == "image/jpg")|| ($_FILES["file_upload"]["type"] == "image/jpeg"))&& in_array($extension, $allowedExts))
	{
		$photoname = $_FILES["file_upload"]["name"];
		if (file_exists("../uploads/" . $photoname))
		{
			die( '<div class="error">Sorry <b>'. $photoname . '</b> already exists</div>');
		}
	
		if(move_uploaded_file($_FILES['file_upload']['tmp_name'], $target)) 
		{
			$query = "INSERT INTO products (products_name,products_title, products_category,products_brand,products_price, products_fabrics,products_color,products_size,products_details,age_group,age,delivery_charge, cash_method,delivery_area,s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,products_quantity,delivery_time, date_added) VALUES ('$photoname','$title','$category','$brand','$price','$fabrics','$product_color','$size','$detail','$age_group','$age','$delivery_charge','$cash_method','$delivery_area','$s1','$s2','$s3','$s4','$s5','$s6','$s7','$s8','$s9','$s10','$quantity','$delivery_time','$date')";
			mysql_query($query); 
			//var_dump($query);
			
			echo '<a href="javascript:history.go(-1)"><font size=1 face=arial>BACK</a>';
			exit();
			
			$sql = "SELECT MAX(id) FROM photos";
			$max = mysql_query($sql);
			$row = mysql_fetch_array($max);
			$maxId = $row['MAX(id)'];
		
			$type = $_FILES["file_upload"]["type"];
			switch($type)
			{
				case "image/jpeg":
				$ext = ".jpeg";
				break;
				case "image/jpg";
				$ext = ".jpg";
				break;			
			}
		
		    //define arguments for the make_thumb function
			$source = "../uploads/".$photoname;
			$destination = "../thumbnails/thumb_". $maxId . $ext ."";			
			//specify your desired width for your thumbnails
			$width = "282";
			//Finally call the make_thumb function
			make_thumb($source,$destination,$width);
		
			$msg = '<div class="success">
						<b>Upload: </b>' . basename($photoname) . '<br />
    					<b>Type: </b>' . $_FILES["file_upload"]["type"] . '<br />
    					<b>Size: </b>' . ceil(($_FILES["file_upload"]["size"] / 1024)) . 'Kb<br />
			  		</div>';
			}	 
			else
			{
				$msg = '<div class="error">Sorry, there was a problem uploading your file.</div>';
			}
		}
		else
		{
			$msg = '<div class="error">The file type you are trying to upload is not allowed!</div>';
		}
}

//$arr_admin_user=is_vaild_admin_user($admin_user_session,$page_name,$user_area);
$admin_user_id=$arr_admin_user['admin_user_id'];
$admin_user_username=$arr_admin_user['admin_user_username'];
$admin_user_security=$arr_admin_user['admin_user_security'];
tracker($tracker_session,$admin_user_id,$member_account_id,$admin_user_session,$member_session);
site_header($page_title,$meta_content,$meta_charset,$meta_keywords,$meta_abstract,$meta_description,$meta_author,$rel,$css,$location,$arr_blue_nav,$arr_red_nav,$arr_gold_nav,$arr_red_nav1,$clock_speed);
?>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Upload Image</title>
<link href="../css/style.css" rel="stylesheet" type="text/css" />
<link href="../../css/text.css" rel="stylesheet" type="text/css" />
</head>

<body>
<center>
<H1>Upload Images Here</H1>(<a href="../" target="_blank">View Gallery</a>)
<div id="upload">
<?php echo $msg; ?>
<form action="" method="post" enctype="multipart/form-data">
<center>
<table cellspacing=0 cellpadding=0 style="border:1px solid #999999" class="arial_000000_11px">
<tr>
<td width="10px"></td>
<td width="150px">Title</td>
<td width="150px" align="left"><input type="text" name="title" class="new_tinput" />
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Category</td>
<td width="150px" align="left">
<input type="text" name="category"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>

<tr>
<td width="10px"></td>
<td width="150px">Brand</td>
<td width="150px" align="left">
<input type="text" name="brand"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Fabrics</td>
<td width="150px" align="left">
<input type="text" name="fabrics"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Color</td>
<td width="150px" align="left">
<input type="text" name="product_color"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Age Group</td>
<td width="150px" align="left">
<input type="text" name="age_group"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Age</td>
<td width="150px" align="left">
<input type="text" name="age"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Size</td>
<td width="150px" align="left">
<input type="text" name="size"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Price</td>
<td width="150px" align="left">
<input type="text" name="price"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>

<tr>
<td width="10px"></td>
<td width="150px">Cash Method</td>
<td width="150px" align="left">
<input type="text" name="cash_method"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>

<tr>
<td width="10px"></td>
<td width="150px">Delivery Charge</td>
<td width="150px" align="left">
<input type="text" name="delivery_charge"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Delivery Area</td>
<td width="150px" align="left">
<input type="text" name="delivery_area"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>

<tr>
<td width="10px"></td>
<td width="150px">Specipication 1</td>
<td width="150px" align="left">
<input type="text" name="s1"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 2</td>
<td width="150px" align="left">
<input type="text" name="s2"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 3</td>
<td width="150px" align="left">
<input type="text" name="s3"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 4</td>
<td width="150px" align="left">
<input type="text" name="s4"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 5</td>
<td width="150px" align="left">
<input type="text" name="s5"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 6</td>
<td width="150px" align="left">
<input type="text" name="s6"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 7</td>
<td width="150px" align="left">
<input type="text" name="s7"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 8</td>
<td width="150px" align="left">
<input type="text" name="s8"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 9</td>
<td width="150px" align="left">
<input type="text" name="s9"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Specipication 10</td>
<td width="150px" align="left">
<input type="text" name="s10"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Quantity</td>
<td width="150px" align="left">
<input type="text" name="quantity"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="150px">Delivery time</td>
<td width="150px" align="left">
<input type="text" name="delivery_time"  class="new_tinput"/>		
</td>
<td width="10px"></td>
</tr>

<script type="text/javascript">
function clearContents(element) {
element.value = '';
}
function searchInputText(element) {
if (element.value == "") {
element.value = "Message Please";
element.style.cssText = "background-color:#e0e0e0;text-align:right;border-left:0px;filter:Alpha(Opacity=5, FinishOpacity=100, Style=1);";
}
}
</script>

<tr>
<td width="10px"></td>
<td width="150px">Detail</td>
<td width="150px" align="left">
<textarea class="arial_333333_11px" rows="4" name="detail" cols="35" style="BACKGROUND-COLOR: #ebebeb;border-color: #5F7EBB;" onfocus="clearContents(this);" onblur="searchInputText(this);return true;">Message Please</textarea>

</td>
<td width="10px"></td>
</tr>

<tr>
<td width="10px"></td>
<td width="150px">Filename:</td>
<td width="150px" align="left">
<input type="file" name="file_upload" id="upload_file" class="new_tinput"/>
</td>
<td width="10px"></td>
</tr>
<tr>
<td width="10px"></td>
<td width="300px" colspan="2">
<input type="submit" name="submit" value="Upload" class="red_form_button"/>
</td>
<td width="10px"></td>
</tr>
</form>
</div>
</p>
</body>
</html>