<?php
include('lib/Session.php');
//include('config/db.php');
Session::init();
include'lib/Database.php';
include'helpers/Format.php';
include'classes/Product.php';
include'classes/Cart.php';
include'classes/Customer.php';
include'classes/Category.php';



//spl_autoload_register(function($class){
 // include "classes/".$class.".php";
//});
  $db   = new Database();
  $fm   = new Format();
  $pd   = new Product();
  $cat  = new Category();
  $ct   = new Cart();
  $cmr  = new Customer();
?>
<?php 
//$baseref="https://StyleBangla.com/";
  $baseref="http://localhost/dhakamarketing/";
  header("Cache-Control: no-cache, must-revalidate");
  header("Pragma: no-cache"); 
  header("Expires: Sat, 26 Jul 1997 05:00:00 GMT"); 
  header("Cache-Control: max-age=2592000");
?>
<!DOCTYPE html>
<html lang="en">

<!-- Mirrored from www.themesground.com/flipmart-demo/HTML/home.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 23 Apr 2018 13:53:08 GMT -->
<head><meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    
<title>Online Shopping for Babies | Style Bangla</title>
<!--<link rel="shortcut icon" type=image/icon href="https://StyleBangla.com/mrrimg/logo_StyleBangla.png">-->
<link rel="icon" href="https://stylebangla.com/mrrimg/logo_slylebangla.ico">
<!-- Meta -->

<meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no">
<meta name="description" content="Style Bangla online shopping in bangladesh with a home delivery. StyleBangla Online Shopping Bd for latest Babies Products, Wmens Fashions,Fashion Apparels. ✓Cash On Delivery ✓Low Prices">
<meta name="author" content="Md. Masud ALi Reza | masud_al@yahoo.com | www.masudalireza.com">
<meta name="keywords" content="Online Shopping Bd, Online Shopping in Bangladesh, online babiess home, babie big store, babies online hopping center,StyleBangla, Web Design Company, Website development company, website design company Bangladesh, best web design company Bangladesh, Web Design and Development Bangladesh, Fashion, Electronics, Mobiles, web hosting domain registration Dhaka Bangladesh, ecommerce solutions Bangladesh">
<meta name="rights" content="StyleBangla" />
  <link rel="canonical" href="https://www.StyleBangla.com/" />
  <link rel="shortlink" href="https://www.StyleBangla.com/" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
<meta http-equiv="Cache-control" content="public">
<meta name="robots" content="all">

<meta property="og:site_name" content="Online Shopping Bd" />
<meta property="og:type" content="article" />
<meta property="og:url" content="https://www.StyleBangla.com/" />
<meta name="twitter:card" content="summary" />
<meta property="og:locality" content="Dhaka" />
<meta property="og:region" content="Dhaka" />
<meta property="og:country_name" content="Bangladesh" />
<meta name="twitter:url" content="https://twitter.com.StyleBangla" />


<!-- Bootstrap Core CSS -->
<link rel="stylesheet" href="assets/css/bootstrap.min.css">

<!-- Customizable CSS -->
<link rel="stylesheet" href="assets/css/main.css">
<link rel="stylesheet" href="assets/css/blue.css">
<link rel="stylesheet" href="assets/css/owl.carousel.css">
<link rel="stylesheet" href="assets/css/owl.transitions.css">
<link rel="stylesheet" href="assets/css/animate.min.css">
<link rel="stylesheet" href="assets/css/rateit.css">
<link rel="stylesheet" href="assets/css/bootstrap-select.min.css">

<!-- Icons/Glyphs -->
<link rel="stylesheet" href="assets/css/font-awesome.css">

<!-- Fonts -->
<link href='http://fonts.googleapis.com/css?family=Kreon:300,400,500,700' rel='stylesheet' type='text/css'>
<link href='http://fonts.googleapis.com/css?family=Roboto:300,400,500,700' rel='stylesheet' type='text/css'>
<link href='https://fonts.googleapis.com/css?family=Open+Sans:400,300,400italic,600,600italic,700,700italic,800' rel='stylesheet' type='text/css'>
<link href='https://fonts.googleapis.com/css?family=Montserrat:400,700' rel='stylesheet' type='text/css'>
<!-- Global site tag (gtag.js) - Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=UA-150934223-1"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'UA-150934223-1');
</script>
<meta name="google-site-verification" content="HmZKXcKHsAC3GtjZp2_a__1LtSV56iiax7MeM2FIUbI" />

<script type="application/ld+json">
{
	"@context": "http://schema.org",
	"@type": "Person",
	"familyName": "Reza",
	"givenName": "Md. Masud Ali",
	"worksFor": "https://StyleBangla.com/",
	"jobTitle": "Freelance Web Developer",
	"alumniOf": "http://Notre Dame College",
	"gender": "http://schema.org/Male",
	"sameAs": ["https://twitter.com/StyleBangla","https://www.facebook.com/StyleBangla"]
}
</script>
</head>
<body class="cnt-home">
    <!-- Load Facebook SDK for JavaScript -->
      <div id="fb-root"></div>
      <script>
        window.fbAsyncInit = function() {
          FB.init({
            xfbml            : true,
            version          : 'v5.0'
          });
        };

        (function(d, s, id) {
        var js, fjs = d.getElementsByTagName(s)[0];
        if (d.getElementById(id)) return;
        js = d.createElement(s); js.id = id;
        js.src = 'https://connect.facebook.net/en_US/sdk/xfbml.customerchat.js';
        fjs.parentNode.insertBefore(js, fjs);
      }(document, 'script', 'facebook-jssdk'));</script>

      <!-- Your customer chat code -->
      <div class="fb-customerchat"
        attribution=setup_tool
        page_id="100681754687326">
      </div>
      <div class="fb-customerchat"
        attribution=setup_tool
        page_id="100681754687326">
      </div>
<!--  HEADER -->
<header class="header-style-1"> 
  <script type="text/javascript" src="//downloads.mailchimp.com/js/signup-forms/popup/unique-methods/embed.js" data-dojo-config="usePlainJson: true, isDebug: false"></script><script type="text/javascript">window.dojoRequire(["mojo/signup-forms/Loader"], function(L) { L.start({"baseUrl":"mc.us4.list-manage.com","uuid":"4bc5d93a9cfe032627f778914","lid":"5f7cb5d720","uniqueMethods":true}) })</script>
  <!-- TOP MENU -->
  <div class="top-bar animate-dropdown" style="background-color:#085B9A">
    <div class="container">
      <div class="header-top-inner">
        <div class="cnt-account">
          <ul class="list-unstyled">
            <?php
              $chkCart = $ct->checkCartTable();
              if($chkCart){ ?>
                <li><a href="cart.php"><i class="icon fa fa-shopping-cart"></i><i>Cart</i></a></li>
                <li><a href="payment.php"><i class="icon fa fa-check"></i><i>Payment</i></a></li>
            <?php } ?>
            <?php
              $cmrId = Session::get("cmrId");
              //echo $cmrId;
              $chkOrder = $ct->checkOrder($cmrId);
              if($chkOrder){ ?>
                <li><a href="orderdetails.php"><i class="icon fa fa-shopping-cart"></i><i>Order</i></a></li>
            <?php } ?>
            <?php
                $login = Session::get("cuslogin");
                  if ($login){
                  //if($cmrId){
            ?>
             <li><a href="profile.php"><i class="icon fa fa-user"></i><i>Profile</i></a> </li>
            <?php } ?>
            <!--
            <li><a href="#"><i class="icon fa fa-user"></i>My Account</a></li>
            -->
            <?php
             // $cmrId = Session::get("cmrId");
              $checkwlist = $pd -> checkWlistData($cmrId); 
                if($cmrId){
            ?>   
            <li><a href="wishlist.php"><i class="icon fa fa-heart"></i><i>WishList</i></a> </li>
            <?php } ?>
            <?php
                //$cmrId = Session::get("cmrId");
                $getPd = $pd -> getCompareData($cmrId); 
                //var_dump($getPd);
                if($cmrId){
            ?>   
            <li><a href="compare.php">&#xf518;<i class="far fa-grin-alt"></i><i>Compare</i></a> </li>
            <?php } ?>
            
            <!--
            <li><a href="#"><i class="icon fa fa-shopping-cart"></i>My Cart</a></li>
            <li><a href="#"><i class="icon fa fa-check"></i>Checkout</a></li>
            -->
            <?php
            $login = Session::get("cuslogin");
			//$CID=Session::get('cmrId');
            if(!$login){
			?>
            <li><a href="checkout.php?f_action="><i class="icon fa fa-lock"></i><i>Login</i></a></li>&nbsp;
			<?php
            }else{ 
            ?>
            <li><font color="white"><i class="fa fa-sign-out"></i></font><a href="logout.php?cid=<?php echo $cmrId; ?>"><i>Logout</i></a>&nbsp;</i>
            <?php
            }
            ?> 
            <?php
            $login = Session::get("cuslogin");
			//$CID=Session::get('cmrId');
            if($login){
			?>
            <li><a href="order_tracking.php"><i class="icon fa fa-lock"></i><i>Order Tracking</i></a></li>&nbsp;
            <?php
            }
            ?> 
           <!-- <li><a href="admin"><i class="icon fa fa-lock"></i><i>Admin Login</i></a></li>&nbsp;-->
          </ul>
        </div>
        <!-- /.cnt-account -->
        
        
        <div class="clearfix"></div>
      </div>
      <!-- /.header-top-inner --> 
    </div>
    <!-- /.container --> 
  </div>
  <!-- /.header-top --> 
  <!-- TOP MENU : END -->
  <div class="main-header"  style="background-color:#D5D7D7">
    <div class="container">
      <div class="row">
        <div class="col-xs-12 col-sm-12 col-md-3 logo-holder"> 
          <!-- LOGO -->
          <div class="logo" style="font-family: Kreon; font-size: 15pt; color: #fff"> <a href="index.php"> 
		  <!--<img src="mrrimg/logo_StyleBangla-261119.png" height="65px" alt="Style Bangla">--><font color="#fff"> Style Bangla</font> </a> </div>
          <!-- LOGO : END --> 
        </div>        
        <div class="col-xs-12 col-sm-12 col-md-7 top-search-holder"> 
          <!-- SEARCH AREA -->
          <div class="search-area">
            <form method="get" action="all-pro-cat.php">
               <input type="hidden" name="f_action" value="search"> 
			   <input type="hidden" name="MasterKey" value=""> 
			   <input type="hidden" name="MasterKey_1" value=""> 
              <div class="control-group">
			  <!--
			  <form method="post" action="search.php">
                <ul class="categories-filter animate-dropdown">
                  <li class="dropdown"> <a class="dropdown-toggle"  data-toggle="dropdown" href="">Categories <b class="caret"></b></a>
                    <ul class="dropdown-menu" role="menu" >
                      <li class="menu-header">Computer</li>
                      <li role="presentation"><a role="menuitem" tabindex="-1" href="">- Clothing</a></li>
                      <li role="presentation"><a role="menuitem" tabindex="-1" href="">- Electronics</a></li>
                      <li role="presentation"><a role="menuitem" tabindex="-1" href="">- Shoes</a></li>
                      <li role="presentation"><a role="menuitem" tabindex="-1" href="">- Watches</a></li>
                    </ul>
                  </li>
                </ul>
				-->
				<input name="search" class="search-field" placeholder="Search here..." />
				<?php
				/*
					$subcatsearch="select * from tbl_subcategory";
					$result=mysqli_query($conn, $subcatsearch);
					while($row_subcat=mysqli_fetch_array($result)){
						$scn=$row_subcat['subcatName'];
				?>
						<option name="<?php echo $scn ; ?>"> <?php echo $scn ; ?><option>
				<?php
					}
					*/
				?>
                
				<input type="submit" value="GO" class="search-button">
                <!--<a class="search-button" href="#" ></a>--> </div>
            </form>
          </div>
          <!-- SEARCH AREA : END --> 
        </div>
        
        <div class="col-xs-12 col-sm-12 col-md-2 animate-dropdown top-cart-row" > 
          <!-- SHOPPING CART DROPDOWN -->          
          <div class="dropdown dropdown-cart"> <a href="#" class="dropdown-toggle lnk-cart" data-toggle="dropdown">
            <div class="items-cart-inner">
              <div class="basket"> <i class="glyphicon glyphicon-shopping-cart"></i> </div>
              <?php
                  $getPro = $ct -> getCartProduct();  
                  if($getPro) {              
                  $result=$getPro->fetch_assoc();
                  }
                  $getData = $ct->checkCartTable();
                  if($getData){
                    $sum = Session:: get("sum") ;
                    $qty = Session:: get("qty") ;
                    //echo "Tk." .$sum." | Qty: ".$qty;
                ?>
              
              <div class="basket-item-count"><span class="count"><?php echo $qty; ?></span></div>
              <div class="total-price-basket"> <span class="lbl">cart -</span> <span class="total-price"> 
                
                <span class="value">
                <?php echo $sum; ?> 
                </span> </span>
                <?php
                    }else{
                    echo'<table><tr><td style="height:12px"></td></tr><tr><td style="text-align:center; font-size:8pt"><i>&nbsp;&nbsp;Empty&nbsp;&nbsp;</i></td></tr></table>';
                  }
                ?>                
              </div>
            </div>
            </a>
            <?php
              if(isset($_GET['cid'])){
                $cmrId = Session::get("cmrId");
                $delData = $ct->delCustomerCart();
                $delComp = $pd->delCompareData($cmrId);
                //Session::destroy();
              }
            ?>
            <ul class="dropdown-menu">
              <li>
                <div class="cart-item product-summary">
                  <div class="row">
                    <div class="col-xs-4">
                      <div class="image"> <a href="detail.php"><img src="admin/<?php echo $result['image']; ?>" ></a> </div>
                    </div>
                    <div class="col-xs-7">
                      <h3 class="name">
                        <a href="">
                          <?php                           
                          echo $fm->textShorten($result['productName'], 25); 
                          ?>                          
                        </a>
                      </h3>
                      <div class="price">Tk. <?php echo $sum; ?></div>
                    </div>
                    <div class="col-xs-1 action"> <a onclick="return confirm('Are you sure to Delete?');" href="?delpro=<?php echo $result['cartId']; ?><i class="fa fa-trash"></i></a> </div>
                  </div>
                </div>
                <!-- /.cart-item -->
                <div class="clearfix"></div>
                <hr>
                <div class="clearfix cart-total">
                  <div class="pull-right"> <span class="text">Sub Total :</span><span class='price'>Tk. <?php echo $sum; ?></span> </div>
                  <div class="clearfix"></div>
                  <a href="checkout.php" class="btn btn-upper btn-primary btn-block m-t-20">Checkout</a> </div>
                <!-- /.cart-total--> 
                
              </li>
            </ul>
            <!-- /.dropdown-menu--> 
          </div>
          <!-- /.dropdown-cart --> 
          
          <!-- SHOPPING CART DROPDOWN : END--> </div>
        <!-- /.top-cart-row --> 
      </div>
      <!-- /.row --> 
      
    </div>
    <!-- /.container --> 
    
  </div>
  <!-- /.main-header --> 
