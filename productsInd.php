<?php
$baseref="http://localhost/silkway_v4/";
include('inc/header.php');
include('config/db.php');
?>
<?php
  //echo session_id();
if(isset($_REQUEST['MasterKey'])){
    $MasterKey=$_REQUEST['MasterKey'];
  }
  if(isset($_REQUEST['MasterKey_1'])){
    $MasterKey_1=$_REQUEST['MasterKey_1'];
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
            <?php
              $sql_c="select catName from tbl_category where catId='$MasterKey'";
              $res_c=mysqli_query($conn,$sql_c);
              $row_c=mysqli_fetch_array($res_c);
              $cn=$row_c['catName'];
             
            ?>
            <h3 class="new-product-title pull-left"><?php echo $row_c['catName']; ?>- <?php echo $MasterKey_1; ?></h3>
          </div>

          <!-- From Database all flash Sale -->
          <div class="tab-content outer-top-xs">

            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">

                  <!-- Item -->
                  <?php                   
                  //if($MasterKey=='4'){
                  $sql_sc="select * from tbl_product where catId='$MasterKey' and subcatName='$MasterKey_1'";
                  //}
                  $res_sc=mysqli_query($conn,$sql_sc);
                        while ($result = mysqli_fetch_array($res_sc)){
                  ?>
                  <div class="item item-carousel">
                    <div class="products">
                      <div class="product">
                        <div class="product-image">
                          <div class="image"> <a href="detail.php"><img  src="admin/<?php echo $result['image']; ?>" alt="<?php echo $result['productName']; ?>"></a> </div>
                          <div class="tag new"><span>new</span></div>
                        </div>
                        <div class="product-info text-left">
                          <h3 class="name"><a href="detail.php"><?php echo $result['productName']; ?></a></h3>
                          <div class="rating rateit-small"></div>
                          <div class="description"></div>
                          <div class="product-price"> <span class="price"> Tk. <?php echo $result['price']; ?> </span> <span class="price-before-discount">Tk. <?php echo $result['pricePre']; ?></span> </div>
                          
                        </div>
                        <div class="cart clearfix animate-effect">
                          <div class="action">
                            <ul class="list-unstyled">
                              <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 
                              <li class="lnk wishlist"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> </li>
                              <li class="lnk"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                            </ul>
                          </div> 
                        </div>
                      </div>
                    </div> 
                  </div>
                <?php } ?>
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