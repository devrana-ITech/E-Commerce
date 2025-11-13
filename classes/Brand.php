<?php
$filepath = realpath(dirname(__FILE__));
include_once ($filepath.'/../lib/Database.php');
include_once ($filepath.'/../helpers/Format.php');
?>
<?php
class Brand{
	private $db;
	private $fm;
		function __construct()
		{
			$this ->db = new Database();
			$this ->fm = new Format();
		}
		public function brandInsert($brandName){
			$brandName = $this -> fm ->validation($brandName);
			$brandName = mysqli_real_escape_string($this->db->link, $brandName);
			if(empty($brandName)){
				$bmsg="<span class='error'>Brand field can not be empty!</span>";
				return $bmsg;
			}else{
				$query="insert into tbl_brand (brandName) values ('$brandName')";
				$brandInsert = $this -> db ->insert($query);
				if($brandInsert){
					$bmsg="<span class='success'>Brand Inserted Successfully</span>";
					return $bmsg;
				}else{
					$bmsg="<span class='error'>Brand Not Inserted</span>";
					return $bmsg;
				}
			}
		}
		public function getAllBrand(){
			$query	="Select * from tbl_brand Order by brandId DESC";
			$result	= $this->db->select($query);
			return $result;
		}
		public function getBrandById($id){
			$query	="Select * from tbl_brand where brandId='$id'";
			$result	= $this->db->select($query);
			return $result;
		}
		public function brandUpdate($brandName, $id){
			$brandName = $this -> fm ->validation($brandName);
			$brandName = mysqli_real_escape_string($this->db->link, $brandName);
			$id 	 = mysqli_real_escape_string($this->db->link, $id);
			if(empty($brandName)){
				$catmsg = "<span class='error'>Brand field can not be empty!</span>";
				return $catmsg;
			}else{
				$query = "UPDATE tbl_brand set brandName='$brandName' where brandId='$id'";
				$update_row	= $this->db->update($query);

				if ($update_row){
					$bmsg="<span class='success'>Brand Updated Successfully</span>";
					return $bmsg;
				}else{
					$bmsg="<span class='error'>Brand Not Updated</span>";
					return $bmsg;
				}
			}
			
		}
		public function delBrandById($id){
			//$query   = "DELETE from tbl_brand where brandId='$id'";
			//$deldata = $this->db->delete($query);

			if ($deldata){
					$bmsg="<span class='success'>Brand Delete Successfully</span>";
					return $bmsg;
				}else{
					$bmsg="<span class='error'>Brand Not Deleted</span>";
					return $bmsg;
				}
		}
}
?>