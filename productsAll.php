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
              //echo $cn;
              $sql_max_subcat="select MAX(subcatId) from tbl_subcategory where catName='$cn'";
              $res_max_subcat=mysqli_query($conn,$sql_max_subcat);
              $row_max_subcat=mysqli_fetch_array($res_max_subcat);
              $one= $row_max_subcat['0'];
              //echo $sql_max_subcat;
              //echo $one;
              //var_dump($row_max_subcat);
             // var_dump($res_max_subcat);

              $sql_max_subcatName="select subcatName from tbl_subcategory where subcatId='$one'";
              $res_max_subcatName=mysqli_query($conn,$sql_max_subcatName);
              $row_max_subcatName=mysqli_fetch_array($res_max_subcatName);
              $oneName= $row_max_subcatName['0'];
              //var_dump($sql_max_subcatName);
            ?>
            <h3 class="new-product-title pull-left"><?php echo $row_c['catName']; ?>- <?php echo $oneName; ?></h3>
          </div>

          <!-- From Database all flash Sale -->
          <div class="tab-content outer-top-xs">

            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">

                  <!-- Item -->
                  <?php
                  
                  if($MasterKey=='4'){
                        $sql_sc="select * from tbl_product where catId='$MasterKey' and subcatName='$oneName'";
                  }else if($MasterKey=='8'){
                      $sql_sc="select * from tbl_product where catId='$MasterKey' and subcatName='$oneName'";
                  }else if($MasterKey=='12'){
                      $sql_sc="select * from tbl_product where catId='$MasterKey' and subcatName='$oneName'";
                 
                  }else if($MasterKey=='28'){
                      $sql_sc="select * from tbl_product where catId='$MasterKey' and subcatName='$oneName'";
                  }else if($MasterKey=='30'){
                      $sql_sc="select * from tbl_product where catId='$MasterKey' and subcatName='$oneName'";
                  }else if($MasterKey=='17'){
                      $sql_sc="select * from tbl_product where catId='$MasterKey' and subcatName='$oneName'";
                  }
                  //var_dump($sql_sc);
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

        <!-- SubCat-2 -->
        <div id="product-tabs-slider" class="scroll-tabs outer-top-vs wow fadeInUp">
          <div class="more-info-tab clearfix ">
            <?php  
              $cn=$row_c['catName'] ;           
              $sql_subcat="select subcatName from tbl_subcategory where catName='$cn'";
              $res_subcat=mysqli_query($conn,$sql_subcat);
              $row_subcat=mysqli_fetch_array($res_subcat);

              $two=$one-1;

              $sql_max_subcatName1="select subcatName from tbl_subcategory where catName='$cn' and subcatId='$two'";
              $res_max_subcatName1=mysqli_query($conn,$sql_max_subcatName1);
              $row_max_subcatName1=mysqli_fetch_array($res_max_subcatName1);
              $twoName= $row_max_subcatName1['0'];
              //var_dump($sql_max_subcatName1);
              if($row_max_subcatName1){
              ?>
            <h3 class="new-product-title pull-left"><?php echo $row_c['catName']; ?>- <?php echo $twoName; ?></h3>
            <?php }else {} ?>
          </div>
          <div class="tab-content outer-top-xs">
            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">
                  <!-- Item -->
                  <?php                   
                  if($MasterKey=='4'){
                    $sql_sc1="select * from tbl_product where catId='$MasterKey' and subcatName='$twoName'";
                  }else  if($MasterKey=='8'){
                    $sql_sc1="select * from tbl_product where catId='$MasterKey' and subcatName='$twoName'";
                  }else  if($MasterKey=='28'){
                    $sql_sc1="select * from tbl_product where catId='$MasterKey' and subcatName='$twoName'";
                  }else  if($MasterKey=='30'){
                    $sql_sc1="select * from tbl_product where catId='$MasterKey' and subcatName='$twoName'";
                  }else  if($MasterKey=='17'){
                    $sql_sc1="select * from tbl_product where catId='$MasterKey' and subcatName='$twoName'";
                  }
                  $res_sc1=mysqli_query($conn,$sql_sc1);
                        while ($result1 = mysqli_fetch_array($res_sc1)){
                  ?>
                  <div class="item item-carousel">
                    <div class="products">
                      <div class="product">
                        <div class="product-image">
                          <div class="image"> <a href="detail.php"><img  src="admin/<?php echo $result1['image']; ?>" alt="<?php echo $result['productName']; ?>"></a> </div>
                          <div class="tag new"><span>new</span></div>
                        </div>
                        <div class="product-info text-left">
                          <h3 class="name"><a href="detail.html"><?php echo $result1['productName']; ?></a></h3>
                          <div class="rating rateit-small"></div>
                          <div class="description"></div>
                          <div class="product-price"> <span class="price"> Tk. <?php echo $result1['price']; ?> </span> <span class="price-before-discount">Tk. <?php echo $result1['pricePre']; ?></span> </div>
                          
                        </div>
                        <div class="cart clearfix animate-effect">
                          <div class="action">
                            <ul class="list-unstyled">
                              <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result1['productId']; ?>" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 
                              <li class="lnk wishlist"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result1['productId']; ?>" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> </li>
                              <li class="lnk"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result1['productId']; ?>" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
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
        <!-- /subcat-2 end --> 

        <!-- SubCat-3 -->
        <div id="product-tabs-slider" class="scroll-tabs outer-top-vs wow fadeInUp">
          <div class="more-info-tab clearfix ">
            <?php  
              //$cn=$row_c['catName'] ;           
              //$sql_subcat="select subcatName from tbl_subcategory where catName='$cn'";
              //$res_subcat=mysqli_query($conn,$sql_subcat);
              //$row_subcat=mysqli_fetch_array($res_subcat);

              $three=$one-2;
              //echo $three;
              $sql_max_subcatName2="select subcatName from tbl_subcategory where catName='$cn' and subcatId='$three'";
              $res_max_subcatName2=mysqli_query($conn,$sql_max_subcatName2);
              $row_max_subcatName2=mysqli_fetch_array($res_max_subcatName2);
              $threeName= $row_max_subcatName2['0'];
              //var_dump($sql_max_subcatName2);
              if($row_max_subcatName2){
            ?>
            <h3 class="new-product-title pull-left"><?php echo $row_c['catName']; ?>- <?php echo $threeName; ?></h3>
            <?php }else {} ?>
          </div>
          <div class="tab-content outer-top-xs">
            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">
                  <!-- Item -->
                  <?php                   
                  if($MasterKey=='$MasterKey'){
                  $sql_sc2="select * from tbl_product where catId='$MasterKey' and subcatName='$threeName'";
                  }else if($MasterKey=='8'){
                  $sql_sc2="select * from tbl_product where catId='$MasterKey' and subcatName='$threeName'";
                  }else if($MasterKey=='28'){
                  $sql_sc2="select * from tbl_product where catId='$MasterKey' and subcatName='$threeName'";
                  }else if($MasterKey=='30'){
                  $sql_sc2="select * from tbl_product where catId='$MasterKey' and subcatName='$threeName'";
                  }else if($MasterKey=='17'){
                  $sql_sc2="select * from tbl_product where catId='$MasterKey' and subcatName='$threeName'";
                  }
                  //var_dump($sql_sc2);
                  $res_sc2=mysqli_query($conn,$sql_sc2);
                        while ($result2 = mysqli_fetch_array($res_sc2)){
                  ?>
                  <div class="item item-carousel">
                    <div class="products">
                      <div class="product">
                        <div class="product-image">
                          <div class="image"> <a href="detail.php"><img  src="admin/<?php echo $result2['image']; ?>" alt="<?php echo $result2['productName']; ?>"></a> </div>
                          <div class="tag new"><span>new</span></div>
                        </div>
                        <div class="product-info text-left">
                          <h3 class="name"><a href="detail.html"><?php echo $result2['productName']; ?></a></h3>
                          <div class="rating rateit-small"></div>
                          <div class="description"></div>
                          <div class="product-price"> <span class="price"> Tk. <?php echo $result2['price']; ?> </span> <span class="price-before-discount">Tk. <?php echo $result2['pricePre']; ?></span> </div>
                          
                        </div>
                        <div class="cart clearfix animate-effect">
                          <div class="action">
                            <ul class="list-unstyled">
                              <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result2['productId']; ?>" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 
                              <li class="lnk wishlist"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result2['productId']; ?>" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> </li>
                              <li class="lnk"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result2['productId']; ?>" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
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
        <!-- /subcat-3 end -->
        
        <!-- SubCat-4 -->
        <div id="product-tabs-slider" class="scroll-tabs outer-top-vs wow fadeInUp">
          <div class="more-info-tab clearfix ">
            <?php  
              //$cn=$row_c['catName'] ;           
              //$sql_subcat="select subcatName from tbl_subcategory where catName='$cn'";
              //$res_subcat=mysqli_query($conn,$sql_subcat);
              //$row_subcat=mysqli_fetch_array($res_subcat);

              $four=$one-3;

              $sql_max_subcatName3="select subcatName from tbl_subcategory where catName='$cn' and subcatId='$four'";
              //var_dump($sql_max_subcatName3);
              $res_max_subcatName3=mysqli_query($conn,$sql_max_subcatName3);
              $row_max_subcatName3=mysqli_fetch_array($res_max_subcatName3);
              $fourName= $row_max_subcatName3['0'];
              //var_dump($sql_max_subcatName2);
              if($row_max_subcatName3){
            ?>
            <h3 class="new-product-title pull-left"><?php echo $row_c['catName']; ?>- <?php echo $fourName; ?></h3>
            <?php }else {} ?>
          </div>
          <div class="tab-content outer-top-xs">
            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">
                  <!-- Item -->
                  <?php                   
                  if($MasterKey=='4'){
                  $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                  }else if($MasterKey=='8'){
                  $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                  }else if($catId=='28'){
                  $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                  }else if($catId=='30'){
                  $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                  }else if($catId=='17'){
                  $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                  }
                  //var_dump( $sql_sc);
                  $res_sc4=mysqli_query($conn,$sql_sc4);
                        while ($result4 = mysqli_fetch_array($res_sc4)){
                  ?>
                  <div class="item item-carousel">
                    <div class="products">
                      <div class="product">
                        <div class="product-image">
                          <div class="image"> <a href="detail.php"><img  src="admin/<?php echo $result4['image']; ?>" alt="<?php echo $result4['productName']; ?>"></a> </div>
                          <div class="tag new"><span>new</span></div>
                        </div>
                        <div class="product-info text-left">
                          <h3 class="name"><a href="detail.html"><?php echo $result4['productName']; ?></a></h3>
                          <div class="rating rateit-small"></div>
                          <div class="description"></div>
                          <div class="product-price"> <span class="price"> Tk. <?php echo $result4['price']; ?> </span> <span class="price-before-discount">Tk. <?php echo $result4['pricePre']; ?></span> </div>
                          
                        </div>
                        <div class="cart clearfix animate-effect">
                          <div class="action">
                            <ul class="list-unstyled">
                              <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result4['productId']; ?>" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 
                              <li class="lnk wishlist"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result4['productId']; ?>" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> </li>
                              <li class="lnk"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result4['productId']; ?>" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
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
        <!-- /subcat-4 end --> 
        
        <!-- SubCat-5 -->
        <div id="product-tabs-slider" class="scroll-tabs outer-top-vs wow fadeInUp">
          <div class="more-info-tab clearfix ">
            <?php  
              //$cn=$row_c['catName'] ;           
              //$sql_subcat="select subcatName from tbl_subcategory where catName='$cn'";
              //$res_subcat=mysqli_query($conn,$sql_subcat);
              //$row_subcat=mysqli_fetch_array($res_subcat);
            
              $five=$one-4;

              $sql_max_subcatName4="select subcatName from tbl_subcategory where catName='$cn' and subcatId='$five'";
              //var_dump($sql_max_subcatName4);
              $res_max_subcatName4=mysqli_query($conn,$sql_max_subcatName4);
              $row_max_subcatName4=mysqli_fetch_array($res_max_subcatName4);
              $fiveName= $row_max_subcatName4['0'];
              if($row_max_subcatName4){
            ?>
            <h3 class="new-product-title pull-left"><?php echo $row_c['catName']; ?>- <?php echo $fiveName; ?></h3>
            <?php }else {} ?>
          </div>
          <div class="tab-content outer-top-xs">
            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">
                  <!-- Item -->
                  <?php                   
                  if($MasterKey=='4'){
                    $sql_sc5="select * from tbl_product where catId='$MasterKey' and subcatName='$fiveName'";
                   }elseif($MasterKey=='8'){
                    $sql_sc5="select * from tbl_product where catId='$MasterKey' and subcatName='$fiveName'";
                   }else if($catId=='28'){
                    $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                   }else if($catId=='30'){
                    $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                   }else if($catId=='17'){
                    $sql_sc4="select * from tbl_product where catId='$MasterKey' and subcatName='$fourName'";
                   }
                    $res_sc5=mysqli_query($conn,$sql_sc5);
                        while ($result5 = mysqli_fetch_array($res_sc5)){
                  ?>
                  <div class="item item-carousel">
                    <div class="products">
                      <div class="product">
                        <div class="product-image">
                          <div class="image"> <a href="detail.php"><img  src="admin/<?php echo $result5['image']; ?>" alt="<?php echo $result5['productName']; ?>"></a> </div>
                          <div class="tag new"><span>new</span></div>
                        </div>
                        <div class="product-info text-left">
                          <h3 class="name"><a href="detail.html"><?php echo $result5['productName']; ?></a></h3>
                          <div class="rating rateit-small"></div>
                          <div class="description"></div>
                          <div class="product-price"> <span class="price"> Tk. <?php echo $result5['price']; ?> </span> <span class="price-before-discount">Tk. <?php echo $result5['pricePre']; ?></span> </div>
                          
                        </div>
                        <div class="cart clearfix animate-effect">
                          <div class="action">
                            <ul class="list-unstyled">
                              <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result5['productId']; ?>" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 
                              <li class="lnk wishlist"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result5['productId']; ?>" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> </li>
                              <li class="lnk"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result5['productId']; ?>" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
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
        <!-- /subcat-5 end -->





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