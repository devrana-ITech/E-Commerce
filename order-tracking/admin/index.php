<?php
session_start();
ob_start();
if(isset($_REQUEST['login_session'])){
	$login_session=$_REQUEST['login_session'];
}
require('../config/db.php');
require("admin_validation.php");
include("../config/config.php");
$page_name="admin/index.php";
$page_title=$page_title;
$page_desc=$page_desc;
$location="administration_index";
$clock_speed=0;
$ip=$_SERVER['REMOTE_ADDR'];
//$baseref='http://localhost/astl_v1/';
?>
<!-- === BEGIN HEADER === -->
<!DOCTYPE html>
<!--[if IE 8]> <html lang="en" class="ie8"> <![endif]-->
<!--[if IE 9]> <html lang="en" class="ie9"> <![endif]-->
<!--[if !IE]><!-->
<html lang="en">
    <!--<![endif]-->
    <head>
        <!-- Title -->
        <title>OUR BLOG</title>
        <!-- Meta -->
        <meta http-equiv="content-type" content="text/html; charset=utf-8" />
        <meta name="description" content="">
        <meta name="author" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
        <!-- Favicon -->
        <link href="mrrimg/astldeda.ico" rel="shortcut icon">
        <!-- Bootstrap Core CSS -->
        <link rel="stylesheet" href="assets/css/bootstrap.css" rel="stylesheet">
        <!-- Template CSS -->
        <link rel="stylesheet" href="assets/css/animate.css" rel="stylesheet">
        <link rel="stylesheet" href="assets/css/font-awesome.css" rel="stylesheet">
        <link rel="stylesheet" href="assets/css/nexus.css" rel="stylesheet">
        <link rel="stylesheet" href="assets/css/responsive.css" rel="stylesheet">
        <link rel="stylesheet" href="assets/css/custom.css" rel="stylesheet">
        <link rel="stylesheet" href="sticky/sticky.css" rel="stylesheet">
        <!-- Google Fonts-->
        <link rel='stylesheet' href='http://fonts.googleapis.com/css?family=Kreon:300,400,700'>   
    </head>
    <body>

            <!-- Phone/Email -->
            <?php
            	//include('header_footer/top_email_nav.php');
            ?>
            <div id="pre-header" class="background-gray-lighter">
                <div class="container no-padding">
                    <div class="row hidden-xs">
			<div class="col-sm-12 padding-vert-5">
                            <?php				
				if(isset($_SESSION['SESS_LOGGEDIN']))
				{
				echo "Logged in as <strong>" . $_SESSION['SESS_USERNAME']. "</strong>[<a href='" . $baseref. "logout.php'>logout</a>]";
				echo "&nbsp;|&nbsp;[<a href='index.php'><i class=icon_profile></i>admin</a>[";
				}
				else
				{				
				echo " <script> window.location='../login.php' </script> ";
				}
				?>
			</div>
                        
                        
                    </div>
                </div>
            </div>
            
            <!-- End Phone/Email -->
            <!-- Header -->
           <h1 style="text-align:center; font-family:Kreon; color:#FD8121"><b>...We here to say something...</b></h1>
            <!-- End Header -->
            <!-- Top Menu -->
            <div id="hornav" class="bottom-border-shadow">
                <div class="container no-padding border-bottom">
                    <div class="row">
                        <div class="col-md-12 no-padding">
                            <div class="visible-lg">
                                <?php
                                	include("nav/top_nav.php");
                                ?>
                            </div>
                        </div>                        
                    </div>
                </div>
            </div>
            <!-- End Top Menu -->
            <!-- === END HEADER === -->
            <!-- === BEGIN CONTENT === -->
            
            <div id="icons" class="bottom-border-shadow">
                <div class="container background-grey bottom-border">
                    <div class="row padding-vert-60">
                        <!-- Icons -->
                        <div class="col-md-4 text-center">
                            <i class="fa-cogs fa-4x color-primary animate fadeIn"></i>
                            <h2 class="padding-top-10 animate fadeIn">Extensive Experience</h2>
                            <p class="animate fadeIn">We'd been recognized as Pioneer and Leader</p>
                        </div>
                        <div class="col-md-4 text-center">
                            <i class="fa-cloud-download fa-4x color-primary animate fadeIn"></i>
                            <h2 class="padding-top-10 animate fadeIn">One-Stop Solution</h2>
                            <p class="animate fadeIn">Our in-house solution will suit any kind of project specifications</p>
                        </div>
                        <div class="col-md-4 text-center">
                            <i class="fa-bar-chart fa-4x color-primary animate fadeIn"></i>
                            <h2 class="padding-top-10 animate fadeIn">Innovative Products</h2>
                            <p class="animate fadeIn">We commit providing high-quality products</p>
                        </div>
                        <!-- End Icons -->
                    </div>
                </div>
            </div>
            <div id="content" class="bottom-border-shadow">
                <div class="container background-white bottom-border">
                    <div class="row margin-vert-30">
                        <!-- Main Text -->
                        <div class="col-md-6">
                            <h2>WELCOME TO ASTL</h2>
                            <p align="justify">Atlanta Steel & Technologies Ltd. Regi. No- C 58065 (71)/05. Registered Limited Company of Bangladesh, Kabi Faruque Sarani, House No-11, Nikunja-2, Khilkhet, Dhaka-1229. Manufacturing plant Bangabandhu Sarak, Asulia, Savar, Dhaka mainly established for manufacturing every kinds of metal towers like as Electric Tower, Wireless Tower, Telephone Tower, Observation Tower and Tower making materials parts Implements and accessories by establishing one or more factory of modern Technology.</p>
                            <p align="justify">With a team of young and energetic engineers and management experts, The Atlanta Steel & Technologies Ltd. reflects a recurring theme of achievements and rapid growth. Having affiliated to the most experienced companies which are major in structural fabrication facilities and in the case of another having high skilled civil Engineering capabilities Atlanta Steel is providing a new dimension in the manufacturing and fabrication of value added steel products in Bangladesh. Although designing manufacturing, fixing steel tower and steel structure is the prime business of Atlanta Steel we also provide Solar Installation and Commissioning work for Telecom Operators, BTS room and tower foundation construction work in telecommunication field.</p>
                        </div>
                        <!-- End Main Text -->
                        <div class="col-md-6">
                            <h3 class="padding-vert-10">Key Features</h3>
                            <p align="justify">The business values of Atlanta Steel & Technologies Ltd. serve as a guide to us in achieving our
corporate vision and mission. It is these values that will help to shape ourselves into a worldclass manufacturer of all kinds metal towers like as Electric Tower, Wireless Tower,Observation Tower and Tower making materials parts Implements Telecommunication
Tower manufacturers, Erector, BTS installer as well as a civil works. In order to attain our
objectives, we have an action oriented policy which is based on:</p>
                            <ul class="tick animate fadeInRight">
                                <li>Technology</li>
                                <li>Expertise</li>
                                <li>Commitment</li>
                                <li>Competitive Price</li>
                                <li>Quality</li>
                                <li>All Module Extensions Included</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Portfolio -->
            <div id="portfolio" class="bottom-border-shadow">
                <div class="container bottom-border">
                    <?php
                    	include('portfolio.php')
                    ?>
                </div>
            </div>
            <!-- End Portfolio -->
            <!-- === END CONTENT === -->
<?php
	include ('header_footer/footer.php');
?>
            <!-- JS -->
            <script type="text/javascript" src="assets/js/jquery.min.js" type="text/javascript"></script>
            <script type="text/javascript" src="assets/js/bootstrap.min.js" type="text/javascript"></script>
            <script type="text/javascript" src="assets/js/scripts.js"></script>
            <!-- Isotope - Portfolio Sorting -->
            <script type="text/javascript" src="assets/js/jquery.isotope.js" type="text/javascript"></script>
            <!-- Mobile Menu - Slicknav -->
            <script type="text/javascript" src="assets/js/jquery.slicknav.js" type="text/javascript"></script>
            <!-- Animate on Scroll-->
            <script type="text/javascript" src="assets/js/jquery.visible.js" charset="utf-8"></script>
            <!-- Sticky Div -->
            <script type="text/javascript" src="assets/js/jquery.sticky.js" charset="utf-8"></script>
            <!-- Slimbox2-->
            <script type="text/javascript" src="assets/js/slimbox2.js" charset="utf-8"></script>
            <!-- Modernizr -->
            <script src="assets/js/modernizr.custom.js" type="text/javascript"></script>
            <!-- End JS -->
    </body>
</html>
<!-- === END FOOTER === -->