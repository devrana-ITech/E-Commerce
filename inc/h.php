<?php
include('lib/Session.php');
Session::init();
include'lib/Database.php';
include'helpers/Format.php';
//include'classes/Cart.php';
spl_autoload_register(function($class){
	include_once "classes/".$class.".php";
});
	$db   = new Database();
	$fm   = new Format();
	$pd   = new Product();
	$cat  = new Category();
	$ct   = new Cart();
	$cmr  = new Customer();
?>
<?php
  header("Cache-Control: no-cache, must-revalidate");
  header("Pragma: no-cache"); 
  header("Expires: Sat, 26 Jul 1997 05:00:00 GMT"); 
  header("Cache-Control: max-age=2592000");
?>

<!DOCTYPE HTML>
<head><meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>River Delta Bd</title>

<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<link href="css/style.css" rel="stylesheet" type="text/css" media="all"/>
<link href="css/menu.css" rel="stylesheet" type="text/css" media="all"/>
<script src="js/jquerymain.js"></script>
<script src="js/script.js" type="text/javascript"></script>
<script type="text/javascript" src="js/jquery-1.7.2.min.js"></script> 
<script type="text/javascript" src="js/nav.js"></script>
<script type="text/javascript" src="js/move-top.js"></script>
<script type="text/javascript" src="js/easing.js"></script> 
<script type="text/javascript" src="js/nav-hover.js"></script>
<link rel='stylesheet' href='http://fonts.googleapis.com/css?family=Kreon:300,400,700'>  
<link href='http://fonts.googleapis.com/css?family=Monda' rel='stylesheet' type='text/css'>
<link href='http://fonts.googleapis.com/css?family=Doppio+One' rel='stylesheet' type='text/css'>
<link rel="icon" href="images/amar-swapno.png">
<script type="text/javascript">
  $(document).ready(function($){
    $('#dc_mega-menu-orange').dcMegaMenu({rowItems:'4',speed:'fast',effect:'fade'});
  });
</script>
<meta name="google-site-verification" content="WKaqtGDzLhkGbHNmHyNR_rsr8AagtOnras5lGVdpvwc" />
</head>
<body>
<table width="100%" height="22px" style="background-color:#022060; font-family:Kreon; font-size:11pt;; color:#fff"><tr>
	<td align="right" valign="middle"><a href="admin/login.php"><font color="white">admin</font></a>&nbsp;|&nbsp;<a href="contact.php"><font color="white">contact</font></a>&nbsp;</td>
</tr></table>
  <div class="wrap">
		<div class="header_top">
			<div class="logo">
				<a href="index.php"><img src="images/amar-swapno.png" alt="Amar Shopno" height="60px"/></a>
			</div>
			  <div class="header_top_right">
			    <div class="search_box">
				    
				    	<?php include ('config/db.php');
						$sql 	= "select productId,productName from tbl_product";	
						//var_dump($sql);				
						$query 	= mysqli_query($conn, $sql);
						?>
						
					<form method="get" action="details.php">
					    	<!--
					    	<input type="text" value="Search for Products" onfocus="this.value = '';" onblur="if (this.value == '') {this.value = 'Search for Products';}"> -->
					    	<select name="proid" style="height:35px; border:0px solid #ddd; width:100%">
					    		<option selected value="">Select any Product</option>
					    		<?php
					    		while($row = mysqli_fetch_assoc($query)){
								$val = $row['productName'];
								$id = $row['productId'];	
								?>
					    		<option value="<?php echo $id; ?>"><?php echo $val; ?></option>
					    		<?php } ?>
					    	</select>
					    	<input type="submit" value="SEARCH">
					    </form>
				    <!--
				    	<input type="text" value="Search for Products" onfocus="this.value = '';" onblur="if (this.value == '') {this.value = 'Search for Products';}"><input type="submit" value="SEARCH">
				    -->
				    </form>
			    </div>
			    <div class="shopping_cart">
					<div class="cart">
						<a href="#" title="View my shopping cart" rel="nofollow">
								<span class="cart_title">Cart</span>
								<span class="no_product">
									<?php
									$getData = $ct->checkCartTable();
									if($getData){
										$sum = Session:: get("sum") ;
										$qty = Session:: get("qty") ;
										echo "Tk." .$sum." | Qty: ".$qty;
									}else{
										echo'Empty';
									}
									?>
								</span>
							</a>
						</div>
			      </div>
			<?php
				if(isset($_GET['cid'])){
					$cmrId = Session::get("cmrId");
					$delData = $ct->delCustomerCart();
					$delComp = $pd->delCompareData($cmrId);
					Session::destroy();
				}
			?>
		    <div class="login" style="font-family:kreon; font-size:15pt;">
		    	<div style="height:5px"></div>
		   	<?php
			$login = Session::get("cuslogin");
			if($login=='false'){
			    echo'<a href="login.php"><font color="#022060">Login</font></a>';
			}else{ ?>
				<a href="?cid=<?php Session::get('cmrId') ?>">Logout</a>
			<?php
			}
			?>
		   	
		    </div>
		 <div class="clear"></div>
	 </div>
	 <div class="clear"></div>
 </div>
<div class="menu" style="font-family: Kreon; background-color:#022060;">
	<ul id="dc_mega-menu-orange" class="dc_mm-orange" style="font-family: Kreon; background-color:#022060;">
	  <li><a href="index.php">Home</a></li>	  
	  <li><a href="topbrands.php">Top Brands</a></li>
	  <?php
	  	$chkCart = $ct->checkCartTable();
	  	if($chkCart){ ?>
	  		<li><a href="cart.php">Cart</a></li>
	  		<li><a href="payment.php">Payment</a></li>
	  <?php } ?>

	  <?php
	    $cmrId = Session::get("cmrId");
	  	$chkOrder = $ct->checkOrder($cmrId);
	  	if($chkOrder){ ?>
	  		<li><a href="orderdetails.php">Order</a></li>
	  <?php } ?>
	  
	  <?php
	  		$login = Session::get("cuslogin");
	  			if ($login){
	  ?>
	   <li><a href="profile.php">Profile</a> </li>
	  <?php } ?>
	  <?php
	  		//$cmrId = Session::get("cmrId");
			$getPd = $pd -> getCompareData($cmrId); 
				if($getPd){
	  ?>	 
	  <li><a href="compare.php">Compare</a> </li>
	  <?php }?>

	  <?php
	  		//$cmrId = Session::get("cmrId");
			$checkwlist = $pd -> checkWlistData($cmrId); 
				if($checkwlist){
	  ?>	 
	  <li><a href="wishlist.php">WishList</a> </li>
	  <?php } ?>

	  <li><a href="contact.php">Contact</a> </li>
	  <div class="clear"></div>
	</ul>
</div>
	
