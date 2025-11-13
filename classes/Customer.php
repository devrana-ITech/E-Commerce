<?php
$filepath = realpath(dirname(__FILE__));
include_once ($filepath.'/../lib/Database.php');
include_once ($filepath.'/../helpers/Format.php');
?>
<?php
class Customer{
	private $db;
	private $fm;

	public function __construct(){
		$this ->db = new Database();
		$this ->fm = new Format();
	}
	
	public function customerRegistration($data){
		$name      = mysqli_real_escape_string($this->db->link, $data['name']);
		$address   = mysqli_real_escape_string($this->db->link, $data['address']);
		$city      = mysqli_real_escape_string($this->db->link, $data['city']);
		$country   = mysqli_real_escape_string($this->db->link, $data['country']);
		$zip       = mysqli_real_escape_string($this->db->link, $data['zip']);
		$phone     = mysqli_real_escape_string($this->db->link, $data['phone']);
		$email     = mysqli_real_escape_string($this->db->link, $data['email']);
		$pass      = mysqli_real_escape_string($this->db->link, $data['pass']);

		if($name=='' || $address=='' || $city=='' || $country=='' || $zip=='' || $phone=='' || $email=='' || $pass==''){
    		$msg="<span class='error'>Fields can not be empty!</span>";
			return $msg;
    	}
    	$mailquery  = "SELECT * FROM tbl_customer WHERE email='$email'";
    	//var_dump($mailquery);
    	$mailchk    = $this->db->select($mailquery);
    	if($mailchk != false){
    		$msg = "<span class='error'>The mail is already Exist !</span>";
    		return $msg;
    	} else {
    		$query="INSERT INTO tbl_customer (name, address, city, country, zip, phone, email, pass)
    		VALUES('$name','$address','$city','$country','$zip','$phone','$email', password('$pass'))";
    		//var_dump($query);
    		$inserted_row = $this ->db->insert($query);
				if($inserted_row){
					$msg="<span class='success'>Customer Inserted Successfully</span>";
					return $msg;
				}else{
					$pmsg="<span class='error'>Customer Not Inserted</span>";
					return $pmsg;
				}
    	}
	}

	public function customerLogin($data){
		$email     = mysqli_real_escape_string($this->db->link, $data['email']);
		$pass      = mysqli_real_escape_string($this->db->link, $data['pass']);
			if(empty($email) || empty($pass)){
				$msg="<span class='error' style='color:red'>Fields can not be empty!</span>";
				return $msg;
			}else{
				$query ="SELECT * FROM tbl_customer WHERE email='$email' AND pass=password('$pass')";
				//var_dump($query);
				$result=$this->db->select($query);
				if($result){
					$value = $result->fetch_assoc();
					Session::set("cuslogin",true);
					Session::set("cmrId", $value['id']);
					Session::set("cmrName", $value['name']);
					header("location:cart.php");
					//echo "<script>window.location = 'payment.php';</script>";
					echo "<script>window.location = 'cart.php';</script>";
				}else{
					$msg="<span class='success'>Email or Password not matched!!!</span>";
					return $msg;
				}
			}
	}

	public function getCustomerData($id){
		$query = "SELECT * FROM tbl_customer WHERE id='$id' order by id DESC";
		$result = $this->db->select($query);
		return $result;
	}
	public function getAllCus(){
		$query = "SELECT * FROM tbl_customer order by id DESC";
		//var_dump($query);
		$result = $this->db->select($query);
		return $result;
	}

	public function customerUpdate($data, $cmrId){
		$name      = mysqli_real_escape_string($this->db->link, $data['name']);
		$address   = mysqli_real_escape_string($this->db->link, $data['address']);
		$city      = mysqli_real_escape_string($this->db->link, $data['city']);
		$country   = mysqli_real_escape_string($this->db->link, $data['country']);
		$zip       = mysqli_real_escape_string($this->db->link, $data['zip']);
		$phone     = mysqli_real_escape_string($this->db->link, $data['phone']);
		$email     = mysqli_real_escape_string($this->db->link, $data['email']);

		if($name=='' || $address=='' || $city=='' || $country=='' || $zip=='' || $phone=='' || $email==''){
    		$msg="<span class='error'>Fields can not be empty!</span>";
			return $msg;
    	
    	} else {
    		$query="UPDATE tbl_customer SET
    			name    ='$name', 
    			address ='$address', 
    			city    ='$city',
    			country ='$country', 
    			zip     ='$zip', 
    			phone   ='$phone', 
    			email   ='$email'
    			WHERE id='$cmrId'";
    		
    		$updated_row = $this ->db->update($query);
				if($updated_row){
					$msg="<span class='success'>Customer Upadted Successfully</span>";
					return $msg;
				}else{
					$msg="<span class='error'>Customer Not Upadted</span>";
					return $msg;
				}
		}

	}
}
?>