<?php
$filepath = realpath(dirname(__FILE__));
include_once($filepath.'/../lib/Database.php');
include_once($filepath.'/../helpers/Format.php');
?>
<?php
class Category{
	private $db;
	private $fm;
		function __construct()
		{
			$this ->db = new Database();
			$this ->fm = new Format();
		}
		public function catInsert($catName){
			$catName = $this -> fm ->validation($catName);
			$catName = mysqli_real_escape_string($this->db->link, $catName);
			if(empty($catName)){
				$catmsg="<span class='error'>Category field can not be empty!</span>";
				return $catmsg;
			}else{
				$query="insert into tbl_category (catName) values ('$catName')";
				$catInsert = $this -> db ->insert($query);
				if($catInsert){
					$catmsg="<span class='success'>Category Inserted Successfully</span>";
					return $catmsg;
				}else{
					$catmsg="<span class='error'>Category Not Inserted</span>";
					return $catmsg;
				}
			}
		}
		public function getAllCat(){
			$query	="Select * from tbl_category Order by catId DESC";
			$result	= $this->db->select($query);
			return $result;
		}
		public function getAllCus(){
		$query = "SELECT * FROM tbl_customer order by id DESC";
		//var_dump($query);
		$result = $this->db->select($query);
		return $result;
	}
		public function getCatById($id){
			$query	="Select * from tbl_category where catId='$id'";
			$result	= $this->db->select($query);
			return $result;
		}
		public function catUpdate($catName, $id){
			$catName = $this -> fm ->validation($catName);
			$catName = mysqli_real_escape_string($this->db->link, $catName);
			$id 	 = mysqli_real_escape_string($this->db->link, $id);
			if(empty($catName)){
				$catmsg = "<span class='error'>Category field can not be empty!</span>";
				return $catmsg;
			}else{
				$query = "UPDATE tbl_category set catName='$catName' where catId='$id'";
				$update_row	= $this->db->update($query);

				if ($update_row){
					$catmsg="<span class='success'>Category Updated Successfully</span>";
					return $catmsg;
				}else{
					$catmsg="<span class='error'>Category Not Updated</span>";
					return $catmsg;
				}
			}
			
		}
		public function delCatById($id){
			//$query   = "DELETE from tbl_category where catId='$id'";
			//$deldata = $this->db->delete($query);

			if ($deldata){
					$catmsg="<span class='success'>Category Delete Successfully</span>";
					return $catmsg;
				}else{
					$catmsg="<span class='error'>Category Not Deleted</span>";
					return $catmsg;
				}
		}
		
}
?>