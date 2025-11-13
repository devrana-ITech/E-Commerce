<?php
$filepath = realpath(dirname(__FILE__));
include_once($filepath.'/../lib/Database.php');
include_once($filepath.'/../helpers/Format.php');
?>
<?php
class SubCategory{
	private $db;
	private $fm;
		function __construct()
		{
			$this ->db = new Database();
			$this ->fm = new Format();
		}
		public function subcatInsert($subcatName){
			//$subcatName = $this -> fm ->validation($subcatName);
			$subcatName = mysqli_real_escape_string($this->db->link, $subcatName);
			$catName=$_REQUEST['catName'];		//$catName    = mysqli_real_escape_string($this->db->link, $data['catName']);
			if(empty($subcatName)){
				$subcatmsg="<span class='error'>Sub-Category field can not be empty!</span>";
				return $subcatmsg;
			}else{
				$query="insert into tbl_subcategory (subcatName, catName) values ('$subcatName','$catName')";
				$subcatInsert = $this -> db ->insert($query);
				if($subcatInsert){
					$subcatmsg="<span class='success'>Sub-Category Inserted Successfully</span>";
					return $subcatmsg;
				}else{
					$subcatmsg="<span class='error'>Sub-Category Not Inserted</span>";
					return $subcatmsg;
				}
			}
		}
		public function getAllsubCat(){
			$query	="Select * from tbl_subcategory Order by subcatId DESC";
			$result	= $this->db->select($query);
			return $result;
		}
		public function getsubCatById($id){
			$query	="Select * from tbl_subcategory where subcatId='$id'";
			$result	= $this->db->select($query);
			return $result;
		}
		public function subcatUpdate($subcatName, $id){
			$subcatName = $this -> fm ->validation($subcatName);
			$subcatName = mysqli_real_escape_string($this->db->link, $subcatName);
			$id 	 = mysqli_real_escape_string($this->db->link, $id);
			if(empty($subcatName)){
				$subcatmsg = "<span class='error'>Sub-Category field can not be empty!</span>";
				return $subcatmsg;
			}else{
				$query = "UPDATE tbl_subcategory set subcatName='$subcatName' where subcatId='$id'";
				$update_row	= $this->db->update($query);

				if ($update_row){
					$subcatmsg="<span class='success'>Sub-Category Updated Successfully</span>";
					return $subcatmsg;
				}else{
					$subcatmsg="<span class='error'>Sub-Category Not Updated</span>";
					return $subcatmsg;
				}
			}
			
		}
		public function delCatById($id){
			$query   = "DELETE from tbl_subcategory where subcatId='$id'";
			$deldata = $this->db->delete($query);

			if ($deldata){
					$subcatmsg="<span class='success'>Sub-Category Delete Successfully</span>";
					return $subcatmsg;
				}else{
					$subcatmsg="<span class='error'>Sub-Category Not Deleted</span>";
					return $subcatmsg;
				}
		}
		
}
?>