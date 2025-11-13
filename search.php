<?php
//$baseref="http://localhost/silkway_v4/";
include('inc/header.php');
include('config/db.php');
?>
<?php
  //echo session_id();
if(isset($_REQUEST['MasterKey'])){
    $MasterKey=$_REQUEST['MasterKey'];
  }
 if(isset($_REQUEST['search'])){
    $search=$_REQUEST['search'];
  }
?> 
  
  <?php include ('nav/nav_top.php'); ?>
  
</header>

<!-- HEADER : END -->
<div class="body-content outer-top-xs" id="top-banner-and-menu">
  <div class="container">
    <div class="row"> 
      <!-- == SIDEBAR == -->
      <div class="col-xs-12 col-sm-12 col-md-3 sidebar"> 
        
        <!-- == TOP NAVIGATION == -->
        <?php include('nav/nav_left.php'); ?>
        <!-- == TOP LEFT NAVIGATION : END == --> 
        
        <!--  HOT DEALS  -->
        <?php //include('nav/hot_deals.php'); ?>
        <!-- HOT DEALS: END --> 
        
        <!-- SPECIAL OFFER -->
        <?php include ('nav/special_offer.php'); ?>
        <!-- SPECIAL OFFER : END --> 
        <!-- PRODUCT TAGS -->
        <?php //include('nav/products_tag.php'); ?>
        <!-- PRODUCT TAGS : END --> 

        <!-- SPECIAL DEALS -->        
        <?php //include('nav/special_deals.php'); ?>
        <!-- SPECIAL DEALS : END --> 
        <!-- NEWSLETTER -->
        <div class="sidebar-widget newsletter wow fadeInUp outer-bottom-small">
          <h3 class="section-title">Newsletters</h3>
          <div class="sidebar-widget-body outer-top-xs">
            <p>Sign Up for Our Newsletter!</p>
            <form>
              <div class="form-group">
                <label class="sr-only" for="exampleInputEmail1">Email address</label>
                <input type="email" class="form-control" id="exampleInputEmail1" placeholder="Subscribe to our newsletter">
              </div>
              <button class="btn btn-primary">Subscribe</button>
            </form>
          </div>
        </div>
        <!-- NEWSLETTER: END --> 
        
        <!-- Testimonials-->
        <?php //include('nav/testimonials.php'); ?>
        <div class="home-banner"> <img src="assets/images/banners/LHS-banner.jpg" alt="Image"> </div>
      </div>
      <!-- SIDEBAR : END --> 
      
      <!-- CONTENT-->
      <div class="col-xs-12 col-sm-12 col-md-9 homebanner-holder"> 
        <!-- SECTION – HERO -->
        
        <?php //include('inc/slider.php'); ?>
        <?php //include('inc/infobox.php'); ?>

        <!-- SubCat-1 -->
        <div id="product-tabs-slider" class="scroll-tabs outer-top-vs wow fadeInUp">
          <div class="more-info-tab clearfix ">
            <script type="text/javascript" src="imageGallery/js/jquery.js"></script>
			<script type="text/javascript" src="imageGallery/js/thickbox.js"></script>
			<link rel="stylesheet" href="imageGallery/css/thickbox.css" type="text/css" media="screen" />
			<link href="imageGallery/css/style.css" rel="stylesheet" type="text/css" />
			<h3>Your Search Result:</h3>
            <?php
                $sql_c="select * from tbl_product where productName like '%$search%'";
              //$sql_c="select subcatName from tbl_subcategory where subcatName like '%$search%'";
			  var_dump($sql_c);
              $res_c=mysqli_query($conn,$sql_c);
              $row_c=mysqli_fetch_array($res_c);
              //$result_1=mysqli_fetch_arra
			  
			  if(!$row_c){
				  echo 'We did not found your item, please try again!!!';
			  }else{
                while($row_1=mysqli_fetch_array($res_c)){
				//$scn=$row_c['subcatName'];  
				//$pn=$row_c['productName'];  
				//$pr=$row_c['price'];
				$pname=$row_1['productName'];
				$image=$row_1['image'];
				$price=$row_1['price'];
				$cat=$row_1['catId'];
				$proid=$row_1['productId'];
				echo '<div id="container" style="border:1px solid #333">	
				<div id="top">' .$pname.'</div>
				<div style="height:15px"></div>
			  			<div id="thumbnail" style="text-align:left;">
			  			<table style="width:81%; border:1px solid #D90000"><tr><td align="center">
			  			<a href="detail.php?proid=' .$proid.'&catId=' .$cat.'">
			  			<img src="https://riverdeltabd.com/admin/'. $image .'" width="118" height="130" alt="'.$pname.'" valign="middle" border="0"/></a>
			  			</td></tr></table>
			  			</div>  		   
			  		    
			  		    <div style="height:15px"></div>
			  		    <div id="infor" style="text-align:left">  		    
			  		    <table width="90%"><tr><td align="center" width="50px" height="10px" style="border: solid 1px #BE1035;">
			  		    <a href="detail.php?proid=' .$proid.'&catId=' .$cat.'">DETAILS</a>
			  		    </td>
			  		    <td width="10px">&nbsp;</td>
			  		    <td width="10px" align="right">Tk.' .$price.'</td>
			  		    <td width="10px">&nbsp;</td>
			  		    </tr></table>
			  		    </a>
			  		    </div>					  
				</div>';
            ?>
            <?php }} ?>
            
          </div>

          <!-- From Database all flash Sale -->
          <div class="tab-content outer-top-xs">

            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">

                  <!-- Item -->
                  
                  <!-- end of Item -->
                </div>
              </div>
            </div>
          </div>
        </div>
        <!-- /subcat-1 end --> 
        <!-- BANNER -->
        <!--
        <div class="wide-banners wow fadeInUp outer-bottom-xs">
          <div class="row">
            <div class="col-md-7 col-sm-7">
              <div class="wide-banner cnt-strip">
                <div class="image"> <img class="img-responsive" src="assets/images/banners/home-banner1.jpg" alt=""> </div>
              </div>
            </div>
            <div class="col-md-5 col-sm-5">
              <div class="wide-banner cnt-strip">
                <div class="image"> <img class="img-responsive" src="assets/images/banners/home-banner2.jpg" alt=""> </div>
              </div>
            </div>
          </div>
        </div>
      -->
        <!-- BANNER : END --> 


        
 

        <!-- WIDE PRODUCTS -->
        <!--
        <div class="wide-banners wow fadeInUp outer-bottom-xs">
          <div class="row">
            <div class="col-md-12">
              <div class="wide-banner cnt-strip">
                <div class="image"> <img class="img-responsive" src="assets/images/banners/home-banner.jpg" alt=""> </div>
                <div class="strip strip-text">
                  <div class="strip-inner">
                    <h2 class="text-right">New Mens Fashion<br>
                      <span class="shopping-needs">Save up to 40% off</span></h2>
                  </div>
                </div>
                <div class="new-label">
                  <div class="text">NEW</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      -->
        <!-- WIDE PRODUCTS : END --> 

        <!-- CATEGORY -->
        <?php //include('products_list.php'); ?>        
        <?php //include('activities_actions.php'); ?> 
        <!-- CATEGORIES : END --> 
      </div>
    </div>

    <?php //include('inc/brand_slider.php'); ?>
  </div>
  <!-- /.container --> 
</div>
<!-- FOOTER -->
<?php include('inc/footer.php'); ?>
<!-- FOOTER : END --> 
> 

<!-- JavaScripts placed at the end of the document so the pages load faster --> 
<?php include('inc/java_file.php'); ?>
</body>
</html>