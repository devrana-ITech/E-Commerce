<?php
$filepath = realpath(dirname(__FILE__));
include_once ($filepath.'/../lib/Session.php');
//include('../lib/Session.php');
Session::checkLogin();
include_once ($filepath.'/../lib/Database.php');
include_once ($filepath.'/../helpers/Format.php');
?>

<?php
	Class Adminlogin{
	private $db;
	private $fm;
		function __construct()
		{
			$this ->db = new Database();
			$this ->fm = new Format();
		}

		public function adminlogin($adminUser, $adminPass){
			$adminUser = $this -> fm ->validation($adminUser);
			$adminPass = $this -> fm ->validation($adminPass);
			$adminUser = mysqli_real_escape_string($this->db->link, $adminUser);
			$adminPass = mysqli_real_escape_string($this->db->link, $adminPass);
			if(empty($adminUser) || empty($adminPass)){
				$loginmsg="Username or Password can not be empty!";
				return $loginmsg;
			}else{
				$query="SELECT * from tbl_admin where adminuser = '$adminUser' AND adminPass=password('$adminPass')";
				//var_dump($query);
				$result = $this->db->select($query);
				if($result != false){
					$value = $result->fetch_assoc();
					Session::set("adminlogin", true);
					Session::set("adminId", $value['adminId']);
					Session::set("adminUser", $value['adminUser']);
					Session::set("adminPass", $value['adminPass']);
					Session::set("adminName", $value['adminName']);
					//header("Location:dashboard.php");
					echo " <script> window.location='dashboard.php' </script> ";
				}else{
					$loginmsg="Username or Password not matched !";
					return $loginmsg;
				}
			}
		}
	}
?>