<?php
$filepath = realpath(dirname(__FILE__));
include_once ($filepath.'/../lib/Database.php');
include_once ($filepath.'/../helpers/Format.php');
?>
<?php
class Cart{
	private $db;
	private $fm;
	function __construct(){
		$this ->db = new Database();
		$this ->fm = new Format();
	}

	public function addToCart($quantity, $id){
		$quantity  = $this -> fm ->validation($quantity);
		$quantity  = mysqli_real_escape_string($this->db->link, $quantity);
		$productId = mysqli_real_escape_string($this->db->link, $id);
		$sId       = session_id();

		$squery = "SELECT * FROM tbl_product WHERE productId='$productId'";
		$result = $this -> db -> select($squery)-> fetch_assoc();
		//echo'<pre>';
		//print_r($result);
		//echo'</pre>';
		$productName = $result['productName'];
		$price       = $result['price'];
		$image       = $result['image'];

		$chquery = "SELECT * FROM tbl_cart WHERE productId='$productId' AND sId='$sId'";
		$getPro = $this -> db -> select($chquery);
		if($getPro){
			$msg ='Product already is in the busket !';
			return $msg;
		}else{
		$query="INSERT into tbl_cart (sId, productId, productName, price , quantity, image)
    		values('$sId','$productId','$productName','$price','$quantity','$image')";
    		$inserted_row = $this -> db ->insert($query);
				if($inserted_row){
					//header ("location:cart.php");
					echo " <script> window.location='cart.php' </script> ";

				}else{
					header ("location:404.php");
				}
		}
	}

	public function getCartProduct(){
		$sId = session_id();
		$query = "SELECT * FROM tbl_cart WHERE sId='$sId'";
		$result = $this->db->select($query);
		return $result;
	}

	public function updateCartQuantity($cartId, $quantity){
		$cartId    = mysqli_real_escape_string($this->db->link, $cartId);
		$quantity  = mysqli_real_escape_string($this->db->link, $quantity);
		$query = "UPDATE tbl_cart set quantity='$quantity' where cartId='$cartId'";
				$update_row	= $this->db->update($query);

				if ($update_row){
					echo "<script>window.location = 'cart.php';</script>";
					//header("location:cart.php");
					//return $msg;
				}else{
					$catmsg="<span class='error'>Quantity Not Updated</span>";
					return $msg;
				}		
	}

	public function delProductByCart($delId){
		$delId    = mysqli_real_escape_string($this->db->link, $delId);
		$query    = "DELETE from tbl_cart where cartId='$delId'";
		$deldata  = $this->db->delete($query);

			if ($deldata){
					echo "<script>window.location='cart.php';</script>";
				}else{
					$msg="<span class='error'>Product Not Deleted</span>";
					return $msg;
				}
	}

	public function checkCartTable(){
		//$query  = "SELECT * FROM tbl_cart";
		$sId = session_id();
		$query = "SELECT * FROM tbl_cart WHERE sId='$sId'";
		$result = $this->db->select($query);
		return $result;
	}

	public function delCustomerCart(){
		$sId   = session_id();
		$query = "DELETE FROM tbl_cart WHERE sId = '$sId'";
		$this->db->delete($query);
	}

	public function orderProduct($cmrId){
		$sId = session_id();
		$query = "SELECT * FROM tbl_cart WHERE sId='$sId'";
		$getPro = $this->db->select($query);
		if($getPro){
			while($result=$getPro->fetch_assoc()){
				$productId = $result['productId'];
				$productName = $result['productName'];
				$quantity = $result['quantity'];
				$price = $result['price'] * $quantity;
				$image = $result['image'];
				
				$query="INSERT into tbl_order (cmrId , productId, productName, quantity, price, image,flag)
    		values('$cmrId','$productId','$productName','$quantity','$price','$image','off')";
    		$inserted_row = $this -> db ->insert($query);
			}
		}
	}

	public function orderProducton($cmrId){
		$cusName=$_REQUEST['cusName'];
		$bankAC=$_REQUEST['bankAC'];
		$cvv=$_REQUEST['cvv'];
		$exp_date=$_REQUEST['exp_date'];
		$sId = session_id();
		$query = "SELECT * FROM tbl_cart WHERE sId='$sId'";
		$getPro = $this->db->select($query);
		if($getPro){
			while($result=$getPro->fetch_assoc()){
				$productId = $result['productId'];
				$productName = $result['productName'];
				$quantity = $result['quantity'];
				$price = $result['price'] * $quantity;
				$image = $result['image'];
				//$cusName      = mysqli_real_escape_string($this->db->link, $data['cusName']);
				//$bankAC      = mysqli_real_escape_string($this->db->link, $data['bankAC']);
				//$cvv      = mysqli_real_escape_string($this->db->link, $data['cvv']);
				//$exp_date      = mysqli_real_escape_string($this->db->link, $data['exp_date']);
				
				$query="INSERT into tbl_order (cmrId , productId, productName, quantity, price, image,cusName,bankAC,cvv,exp_date,flag)
    		values('$cmrId','$productId','$productName','$quantity','$price','$image','$cusName','$bankAC','$cvv','$exp_date','on')";
    		$inserted_row = $this -> db ->insert($query);
			}
		}
	}
	//echo $query;
	public function payableAmount($cmrId){
		$query = "SELECT price FROM tbl_order WHERE cmrId='$cmrId'";
		//$dtt=NOW();
		//$query = "SELECT price FROM tbl_order WHERE cmrId = '$cmrId' AND  dt = '$dtt'";
		//var_dump($query);
		$result = $this->db->select($query);
		return $result;
	}

	public function getOrderedProduct($cmrId){
		$query = "SELECT * FROM tbl_order WHERE cmrId='$cmrId' ORDER BY dt DESC";
		//$query = "SELECT * FROM tbl_order WHERE cmrId='$cmrId' ORDER BY productId DESC";
		$result = $this->db->select($query);
		return $result;
	}

	public function checkOrder($cmrId){
		$query = "SELECT * FROM tbl_order WHERE cmrId='$cmrId'";
		$result = $this->db->select($query);
		return $result;
	}

	public function getAllOrderProduct(){
		$query = "SELECT * FROM tbl_order ORDER by dt DESC";
		$result = $this->db->select($query);
		return $result;
	}
	public function productShift($id,$dt,$price){
		$id 	 = mysqli_real_escape_string($this->db->link, $id);
		$dt 	 = mysqli_real_escape_string($this->db->link, $dt);
		$price 	 = mysqli_real_escape_string($this->db->link, $price);

		$query = "UPDATE tbl_order 
				  SET
				  status ='1' where cmrId='$id' AND dt='$dt' AND price='$price'";
		$update_row	= $this->db->update($query);

		if ($update_row){
			$msg="<span class='success'>Updated Successfully</span>";
				return $msg;
		}else{
			$msg="<span class='error'>Not Updated</span>";
				return $msg;
		}
	}

	public function delProductShift($id,$time,$price){
		$id 	 = mysqli_real_escape_string($this->db->link, $id);
		$dt 	 = mysqli_real_escape_string($this->db->link, $time);
		$price 	 = mysqli_real_escape_string($this->db->link, $price);
		
		// insert into sell table masud
		$query_1 = "SELECT * FROM tbl_order WHERE cmrId='$id' AND dt='$dt' AND price='$price'";
		$getSelPro = $this->db->select($query_1);
		if($getSelPro){
			while($result_1=$getSelPro->fetch_assoc()){
				$productId = $result_1['productId'];
				$productName = $result_1['productName'];
				$quantity = $result_1['quantity'];
				$price = $result_1['price'] * $quantity;
				$image = $result_1['image'];
			}
		
		
		$in="INSERT into tbl_sales (cmrId , productId, productName, quantity, price, image, udate)
    		values('$id','$productId','$productName','$quantity','$price','$image',curdate())";
    		$inserted_row = $this -> db ->insert($in);
			//}
		//var_dump($query_1);	
		// end of insert into sell table masud

		$query   = "DELETE FROM tbl_order WHERE cmrId='$id' AND dt='$dt'";// AND price='$price'";
		//var_dump($query);
		$deldata = $this->db->delete($query);

			if ($deldata){
					$catmsg="<span class='success'>Data Delete from order inserted into Sales Table</span>";
					return $catmsg;
				}else{
					$catmsg="<span class='error'>Data Not Deleted</span>";
					return $catmsg;
				}
		}
	}

	public function productShiftConfirm($id,$time,$price){
		$id 	 = mysqli_real_escape_string($this->db->link, $id);
		$dt 	 = mysqli_real_escape_string($this->db->link, $time);
		$price 	 = mysqli_real_escape_string($this->db->link, $price);

		$query = "UPDATE tbl_order 
				  SET
				  status ='2' where cmrId='$id' AND dt='$dt' AND price='$price'";
		$update_row	= $this->db->update($query);

		if ($update_row){
			$msg="<span class='success'>Updated Successfully</span>";
				return $msg;
		}else{
			$msg="<span class='error'>Not Updated</span>";
				return $msg;
		}
	}

}
?>