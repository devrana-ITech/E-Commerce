<?php
$filepath = realpath(dirname(__FILE__));
include_once ($filepath.'/../lib/Database.php');
include_once ($filepath.'/../helpers/Format.php');
?>
<?php
class Product{
	private $db;
	private $fm;
	function __construct(){
		$this ->db = new Database();
		$this ->fm = new Format();
	}
	public function productInsert($data, $file){
		$productName 		= $this -> fm ->validation($data['productName']);
		$productName 		= mysqli_real_escape_string($this->db->link, $data['productName']);
		$catId       		= mysqli_real_escape_string($this->db->link, $data['catId']);
		$brandId     		= mysqli_real_escape_string($this->db->link, $data['brandId']);
		$body        		= mysqli_real_escape_string($this->db->link, $data['body']);
		$price       		= mysqli_real_escape_string($this->db->link, $data['price']);
		$type        		= mysqli_real_escape_string($this->db->link, $data['type']);
		$subcatName        	= mysqli_real_escape_string($this->db->link, $data['subcatName']);
		$productType    	= mysqli_real_escape_string($this->db->link, $data['type']);

		$permited  = array('jpg', 'jpeg', 'png', 'gif');
    	$file_name = $file['image']['name'];
    	$file_size = $file['image']['size'];
    	$file_temp = $file['image']['tmp_name'];

    	$div = explode('.', $file_name);
    	$file_ext = strtolower(end($div));
    	$unique_image = substr(md5(time()), 0, 10).'.'.$file_ext;
    	$uploaded_image = "uploads/".$unique_image;
    	if($productName=='' || $catId=='' || $brandId=='' || $body=='' || $price=='' || $file_name=='' || $type==''){
    		$pmsg="<span class='error'>Fields can not be empty!</span>";
			return $pmsg;

    	}elseif ($file_size >1048567) {
     		echo "<span class='error'>Image Size should be less then 1MB! </span>";
    	} elseif (in_array($file_ext, $permited) === false) {
     		echo "<span class='error'>You can upload only:-" .implode(', ', $permited)."</span>";

    	}else{
    		move_uploaded_file($file_temp, $uploaded_image);
    		$query="INSERT into tbl_product (productName, catId, brandId, body, price, image, type,subcatName,productType)
    		values('$productName','$catId','$brandId','$body','$price','$uploaded_image','$type',
    		'$subcatName','$productType')";

    		$productInsert = $this -> db ->insert($query);
				if($productInsert){
					$pmsg="<span class='success'>Product Inserted Successfully</span>";
					return $pmsg;
				}else{
					$pmsg="<span class='error'>Product Not Inserted</span>";
					return $pmsg;
				}
    	}
	}
	public function getAllProduct(){
		/*
			$query	="Select * from tbl_product Order by productId DESC";
		*/
		$query="SELECT p.*, c.catName, b.brandName
		FROM tbl_product as p, tbl_category as c, tbl_brand as b
		WHERE p.catId = c.catId AND p.brandId = b.brandId
		ORDER BY p.productId DESC";
		$result	= $this->db->select($query);
		return $result;
		}
	public function getAllProById($id){
		$query = "SELECT * from tbl_product where productId='$id'";
		$result	= $this->db->select($query);
		return $result;
	}
	public function productUpdate($data, $file, $id){
		$productName 	= $this -> fm ->validation($data['productName']);
		$productName 	= mysqli_real_escape_string($this->db->link, $data['productName']);
		$catId       	= mysqli_real_escape_string($this->db->link, $data['catId']);
		$brandId     	= mysqli_real_escape_string($this->db->link, $data['brandId']);
		$subcatName     = mysqli_real_escape_string($this->db->link, $data['subcatName']);
		$body        	= mysqli_real_escape_string($this->db->link, $data['body']);
		$price       	= mysqli_real_escape_string($this->db->link, $data['price']);
		$type        	= mysqli_real_escape_string($this->db->link, $data['type']);
		//$productType    = mysqli_real_escape_string($this->db->link, $data['productType']);
		$pricePre       = mysqli_real_escape_string($this->db->link, $data['pricePre']);

		$permited  = array('jpg', 'jpeg', 'png', 'gif');
    	$file_name = $file['image']['name'];
    	$file_size = $file['image']['size'];
    	$file_temp = $file['image']['tmp_name'];

    	$div = explode('.', $file_name);
    	$file_ext = strtolower(end($div));
    	$unique_image = substr(md5(time()), 0, 10).'.'.$file_ext;
    	$uploaded_image = "uploads/".$unique_image;
    	if($productName=='' || $catId=='' || $brandId=='' || $body=='' || $price=='' || $type=='' || 
    		$pricePre==''){
    		$pmsg="<span class='error'>Fields can not be empty!</span>";
			return $pmsg;

    	}else{

    		if(!empty($file_name)){

    		if ($file_size >1048567) {
     			echo "<span class='error'>Image Size should be less then 1MB! </span>";
    		} elseif (in_array($file_ext, $permited) === false) {
     			echo "<span class='error'>You can upload only:-" .implode(', ', $permited)."</span>";

    		}else{
    			move_uploaded_file($file_temp, $uploaded_image);
    			//$query="INSERT into tbl_product (productName, catId, brandId, body, price, image, type)
    			//values('$productName','$catId','$brandId','$body','$price','$uploaded_image','$type')";
    			$query= "UPDATE tbl_product SET
    					 productName = '$productName',
    					 catId 		 = '$catId',
    					 brandId     = '$brandId',
    					 body        = '$body',
    					 price       = '$price',
    					 image       = '$uploaded_image',
    					 type        = '$type',
    					 pricePre    = '$pricePre' 
    					 WHERE productId='$id'";
				//var_dump($query);
    			$productUpdate = $this -> db ->update($query);
    			
					if($productUpdate){
						$pmsg="<span class='success'>Product Updated Successfully</span>";
						return $pmsg;
					}else{
						$pmsg="<span class='error'>Product Not Updated</span>";
						return $pmsg;
					}
    		}

    		}else{

    			$query= "UPDATE tbl_product SET
    					 productName = '$productName',
    					 catId 		 = '$catId',
    					 brandId     = '$brandId',
    					 body        = '$body',
    					 price       = '$price',
    					 pricePre    = '$pricePre', 
    					 type        = '$type' 
    					 WHERE productId='$id'";
    					 //var_dump($query);
    			$productUpdate = $this -> db ->update($query);
					if($productUpdate){
						$pmsg="<span class='success'>Product Updated Successfully</span>";
						return $pmsg;
					}else{
						$pmsg="<span class='error'>Product Not Updated</span>";
						return $pmsg;
					}

    		}

		}

	}
	
	
	public function delProById($id){
		$query   = "SELECT * FROM tbl_product WHERE productId='$id'";
		$getData = $this -> db -> select($query);
		if($getData){
			while ($delImg = $getData -> fetch_assoc()){
				$delLink = $delImg['image'];
				UNLINK($delLink);
			}
		}

		$delquery = "DELETE from tbl_product WHERE productId='$id'";
		$deldata = $this-> db ->delete($delquery);

			if ($deldata){
					$msg="<span class='success'>Product Delete Successfully</span>";
					return $msg;
				}else{
					$msg="<span class='error'>Product Not Deleted</span>";
					return $msg;
				}
	}
	
	public function getFeaturedProduct(){
		$query	="SELECT * from tbl_product where type='0' ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	public function getGeneralProduct(){
		$query	="SELECT * FROM `tbl_product` WHERE catId='8' and subcatName IN ('Polo','Jeans','T-Shirt','Maplar','Mens-Pullover') ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	
	public function getPanjabiF(){
		$query	="SELECT * from tbl_product where subcatName='Panjabi & Fatua' ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	
	public function getBTProduct(){
		$query	="SELECT * from tbl_product where catId='11' ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	
	public function getWomensFashionProduct(){
		$query	="SELECT * from tbl_product where catId='28' and type IN(1,2,3,4) ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	public function getMEProduct(){
		$query	="SELECT * from tbl_product where catId='33' ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	
	public function getGeneralWProduct(){
		$query	="SELECT * from tbl_product where catId='13' and type IN(1,2,3,4) ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	
	public function getMultiProduct(){
		$query	="SELECT * from tbl_product where catId='14' ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	
	public function getBeautyProduct(){
		$query	="SELECT * from tbl_product where catId='30' ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	public function getXIAOMIProduct(){
		$query	="SELECT * from tbl_product where brandId='35' ORDER BY productId DESC";
		$result	= $this->db->select($query);
		return $result;
	}
	
	public function getFlashProduct(){
		$query	="SELECT * from tbl_product where type='2' ORDER BY productId DESC LIMIT 10";
		$result	= $this->db->select($query);
		return $result;
//var_dump($query);
	}

	public function getNeProduct(){
		$query	="SELECT * from tbl_product ORDER BY productId DESC LIMIT 4";
		//$query	="SELECT * from tbl_product where type='1' ORDER BY productId DESC LIMIT 4";
		$result	= $this->db->select($query);
		return $result;
	}
	public function getSingleProduct($id){
		$query="SELECT p.*, c.catName, b.brandName
		FROM tbl_product as p, tbl_category as c, tbl_brand as b
		WHERE p.catId = c.catId AND p.brandId = b.brandId AND p.productId='$id'";
		//var_dump($query);
		$result	= $this->db->select($query);
		return $result;
		
	}
//var_dump($query);
	public function latestFromBata(){
		$query	="SELECT * from tbl_product WHERE brandId='1' ORDER BY productId DESC LIMIT 1";
		$result	= $this->db->select($query);
		return $result;
	}
	public function latestFromApex(){
		$query	="SELECT * from tbl_product WHERE brandId='2' ORDER BY productId DESC LIMIT 1";
		$result	= $this->db->select($query);
		return $result;
	}
	public function latestFromGeneral(){
		$query	="SELECT * from tbl_product WHERE brandId='4' ORDER BY productId DESC LIMIT 1";
		$result	= $this->db->select($query);
		return $result;
	}
	public function latestFromBay(){
		$query	="SELECT * from tbl_product WHERE brandId='7' ORDER BY productId DESC LIMIT 1";
		$result	= $this->db->select($query);
		return $result;
	}

	public function prouctByCat($id){
		$catId   = mysqli_real_escape_string($this->db->link, $id);
		$query	= "SELECT * from tbl_product WHERE catId='$catId'";
		$result	= $this->db->select($query);
		return $result;
	}
	public function insertCompareData($cmprid, $cmrId){
		$cmrId       = mysqli_real_escape_string($this->db->link, $cmrId);
		$productId   = mysqli_real_escape_string($this->db->link, $cmprid);

		$cquery = "SELECT * FROM tbl_compare WHERE cmrId='$cmrId' AND productId='$productId'";
		$check = $this->db->select($cquery);
		if($check){
			$msg="<span class='error'>Already Added !</span>";
			return $msg;
		}

		$query = "SELECT * FROM tbl_product WHERE productId='$productId'";
		$result = $this->db->select($query)->fetch_assoc();
		if($result){
				$productId = $result['productId'];
				$productName = $result['productName'];
				$price = $result['price'];
				$image = $result['image'];
				
				$query="INSERT into tbl_compare (cmrId , productId, productName, price, image)
    		values('$cmrId','$productId','$productName','$price','$image')";
    		//var_dump($query);
    		$inserted_row = $this -> db ->insert($query);
    		if ($inserted_row){
					$msg="<span class='success'>Added! Check Compare Page</span>";
					return $msg;
				}else{
					$msg="<span class='error'>Data Not Inserted</span>";
					return $msg;
				}
			}
	}
	public function getCompareData($cmrId){
		//$cmrId 	 = mysqli_real_escape_string($this->db->link, $cmrId);
		$query = "SELECT * FROM tbl_compare WHERE cmrId='$cmrId' ORDER BY id DESC";
		$result = $this->db->select($query);
		return $result;
	}

	public function delCompareData($cmrId){
		$query = "DELETE FROM tbl_compare WHERE cmrId='$cmrId'";
		$deldata = $this-> db ->delete($query);
	}

	/*public function saveWishListData($id, $cmrId){

		$cquery = "SELECT * FROM tbl_wlist WHERE cmrId='$cmrId' AND productId='$id'";
		$check = $this->db->select($cquery);
		if($check){
			$msg="<span class='error'>Already Added !</span>";
			return $msg;
		}

		$pquery = "SELECT * FROM tbl_product WHERE productId='$id'";
		$result = $this->db->select($pquery)->fetch_assoc();
		if($result){			
				$productId = $result['productId'];
				$productName = $result['productName'];
				$price = $result['price'];
				$image = $result['image'];
				
				$query="INSERT into tbl_wlist (cmrId , productId, productName, price, image)
    		values('$cmrId','$productId','$productName','$price','$image')";
    		$inserted_row = $this -> db ->insert($query);
    		if ($inserted_row){
					$msg="<span class='success'>Added! Check WishList Page</span>";
					return $msg;
				}else{
					$msg="<span class='error'>Data Not Inserted</span>";
					return $msg;
				}
			}
	}
*/
	public function checkWlistData($cmrId){
		$wquery = "SELECT * FROM tbl_wlist WHERE cmrId='$cmrId' ORDER BY id DESC";
		//var_dump($wquery);
		$result = $this->db->select($wquery);
		return $result;
	}

	public function delWlistData($cmrId, $productId){
		$query = "DELETE FROM tbl_wlist WHERE productId='$productId' AND cmrId='$cmrId'";
		$deldata = $this-> db ->delete($query);
	}
}
?>