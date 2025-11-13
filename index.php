<?php
//$baseref="https://riverdeltabd.com/";
include('inc/header.php');
include('config/db.php');
?>
<?php
  //echo session_id();
?> 
<?php include ('nav/nav_top.php'); ?>
</header>
<!-- HEADER : END -->
<div class="body-content outer-top-xs" id="top-banner-and-menu">
	  <div class="container" style="width:1280px; border:0px solid #fff; flex-items:center">
		<div class="row">      
			<div class="col-xs-12 col-sm-12 col-md-12 sidebar" >
			<img src="assets/img/slideshow/b1.jpg" width="100%">
			</div>
		</div>
	</div>
</div>	
<div class="body-content outer-top-xs" id="top-banner-and-menu">
  <div class="container" style="width:1280px; border:0px solid #fff; flex-items:center">
    <div class="row">      
      <!-- CONTENT-->
      <div class="col-xs-12 col-sm-12 col-md-9 homebanner-holder">		
        <?php include('inc/slider.php'); ?> 
	  </div>
	  <div class="col-xs-12 col-sm-12 col-md-3 sidebar"> 
	  <!--<iframe style="width:100%; height:450px; border:0px solid #ddd;" src="nav/nav_left.php"></iframe>-->
        <?php include('nav/nav_left.php'); ?>    
      </div>
      <!-- SIDEBAR : END --> 
	  <div class="col-xs-12 col-sm-12 col-md-12 homebanner-holder"> 
        <!-- SCROLL TABS -->
        <div id="product-tabs-slider" class="scroll-tabs outer-top-vs wow fadeInUp">
          <div class="more-info-tab clearfix ">
            <h3 class="new-product-title pull-left">Flash Sale</h3>
            <ul class="nav nav-tabs nav-tab-line pull-right" id="new-products-1">
              <li><a href="<?php echo $baseref; ?>all-pro-cat.php?f_action=all">All</a></li>
              <li><a href="<?php echo $baseref; ?>all-pro-cat.php?f_action=cat&action=&cid=12&MasterKey=12">Kids Home</a></li>
              <li><a href="<?php echo $baseref; ?>all-pro-cat.php?f_action=cat&action=&cid=11&MasterKey=11">Kids Toys</a></li>
              <li><a href="<?php echo $baseref; ?>all-pro-cat.php?f_action=cat&action=&cid=13&MasterKey=13">Wommen's Wear</a></li>
            </ul>
            <!-- /.nav-tabs --> 
          </div>

          <!-- From Database all flash Sale -->
          <div class="tab-content outer-top-xs">

            <div class="tab-pane in active" id="all">              
              <div class="product-slider">
                <div class="owl-carousel home-owl-carousel custom-carousel owl-theme" data-item="4">

                  <!-- Item -->
                  <?php
                    $getFlashpd = $pd-> getFlashProduct();
                      if($getFlashpd){
                        while ($result = $getFlashpd->fetch_assoc()){
                  ?>
                  <div class="item item-carousel">
                    <div class="products">
                      <div class="product">
                        <div class="product-image">
                          <div class="image"> <a href="detail.php?proid=<?php echo $result['productId']; ?>"><img  src="admin/<?php echo $result['image']; ?>" alt="<?php echo $result['productName']; ?>" class="zoom prettyPhoto"></a> </div>
                          <div class="tag new"><span>new</span></div>
                        </div>
                        <div class="product-info text-left">
                          <h3 class="name"><a href="detail.php?proid=<?php echo $result['productId']; ?>"><?php echo $result['productName']; ?></a></h3>
                          <div class="rating rateit-small"></div>
                          <div class="description"></div>
                          <div class="product-price"> <span class="price"> Tk. <?php echo $result['price']; ?> </span> <span class="price-before-discount">Tk. <?php echo $result['pricePre']; ?></span> </div>
                          
                        </div>
                        <div class="cart clearfix animate-effect">
                          <div class="action">
                            <ul class="list-unstyled">
                              <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 
							  
                              <li class="lnk wishlist">
							  <?php $id=$result['productId']; ?>
							  <?php 
							  echo"<a href='quick_view.php?pro_id=".$id."' data-toggle='modal' data-target='#Modal_QV' data-id='".$id."'><i class='fa fa-eye'></i><span class='tooltipp'></span></a>";
							  ?>
							  <!--<a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> -->
							  </li>
                              <li class="lnk"> <a data-toggle="tooltip" class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                            </ul>
                          </div> 
                        </div>
                      </div>
                    </div> 
                  </div>
                <?php }} ?>
                  <!-- end of Item -->
                </div>
              </div>
            </div>
          </div>
          <!-- end of From Database all flash Sale -->

        </div>
        <!-- /.scroll-tabs --> 
        <!-- Exclusive Wonens PRODUCTS -->
       
        <section class="section featured-product wow fadeInUp">
          <h3 class="section-title">Baby Toys</h3>
            <ul class="nav nav-tabs nav-tab-line pull-right" id="new-products-1">
              <li><a href="<?php echo $baseref;?>all-pro-cat.php?f_action=baby_toy&MasterKey=11">All Babies Exclusive</a></li>
            </ul>
          <div class="owl-carousel home-owl-carousel custom-carousel owl-theme outer-top-xs">
            
            <?php
              $getBTpd = $pd-> getBTProduct();
                if($getBTpd){
                  while ($result = $getBTpd->fetch_assoc()){
            ?>
            <div class="item item-carousel">
              <div class="products">
                <div class="product">
                  <div class="product-image">
                    <div class="image"> 
                      <a href="detail.php?proid=<?php echo $result['productId']; ?>"><img src="<?php echo $baseref; ?>admin/<?php echo $result['image']; ?>" alt="<?php echo $result['productName']; ?>"></a>
                    </div>                    
                    <div class="tag new"><span>new</span></div>
                  </div>
                  
                  <div class="product-info text-left">
                    <h3 class="name"><a href="detail.php?proid=<?php echo $result['productId']; ?>"><?php echo $result['productName']; ?></a></h3>
                    <div class="rating rateit-small"></div>
                    <div class="description"></div>
                    <div class="product-price"> <span class="price">Tk. <?php echo $result['price']; ?> </span> <span class="price-before-discount"></span> </div>                    
                  </div>
                  <div class="cart clearfix animate-effect">
                    <div class="action">
                      <ul class="list-unstyled">                       
                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 

                        <li class="lnk wishlist">
							  <?php $id=$result['productId']; ?>
							  <?php 
							  echo"<a href='quick_view.php?pro_id=".$id."' data-toggle='modal' data-target='#Modal_QV' data-id='".$id."'><i class='fa fa-eye'></i><span class='tooltipp'></span></a>";
							  ?>				  
							  </li>
                        
                        </li>
                        <li class="lnk"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                      </ul>
                    </div>
                  </div>
                </div>                
              </div>
            </div>
            <?php }} ?>
          </div> 
        </section> 
        <!-- end of Womens Exclusive -->
        <!-- General Wonens PRODUCTS -->
       
        <section class="section featured-product wow fadeInUp">
          <h3 class="section-title">Mother's Care</h3>
          <ul class="nav nav-tabs nav-tab-line pull-right" id="new-products-1">
              <li><a href="<?php echo $baseref; ?>all-pro-cat.php?f_action=all-womens-fashion">All</a></li>
            </ul>
          <div class="owl-carousel home-owl-carousel custom-carousel owl-theme outer-top-xs">
            
            <?php
              $getGWpd = $pd-> getGeneralWProduct();
                if($getGWpd){
                  while ($result = $getGWpd->fetch_assoc()){
            ?>
            <div class="item item-carousel">
              <div class="products">
                <div class="product">
                  <div class="product-image">
                    <div class="image"> 
                      <a href="detail.php?proid=<?php echo $result['productId']; ?>"><img src="admin/<?php echo $result['image']; ?>" alt="<?php echo $result['productName']; ?>"></a>
                    </div>                    
                    <div class="tag new"><span>new</span></div>
                  </div>
                  
                  <div class="product-info text-left">
                    <h3 class="name"><a href="detail.php?proid=<?php echo $result['productId']; ?>"><?php echo $result['productName']; ?></a></h3>
                    <div class="rating rateit-small"></div>
                    <div class="description"></div>
                    <div class="product-price"> <span class="price">Tk. <?php echo $result['price']; ?> </span> <span class="price-before-discount"></span> </div>                    
                  </div>
                  <div class="cart clearfix animate-effect">
                    <div class="action">
                      <ul class="list-unstyled">                       
                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 

                        <li class="lnk wishlist">
							  <?php $id=$result['productId']; ?>
							  <?php 
							  echo"<a href='quick_view.php?pro_id=".$id."' data-toggle='modal' data-target='#Modal_QV' data-id='".$id."'><i class='fa fa-eye'></i><span class='tooltipp'></span></a>";
							  ?>				  
							  </li>
                        
                        </li>
                        <li class="lnk"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                      </ul>
                    </div>
                  </div>
                </div>                
              </div>
            </div>
            <?php }} ?>
          </div> 
        </section> 
        <!-- end of Womens General -->
        
        <!-- BANNER -->
        
        <div class="wide-banners wow fadeInUp outer-bottom-xs">
          <div class="row">
            <div class="col-md-7 col-sm-7">
              <div class="wide-banner cnt-strip">
                <div class="image"><a href="https://ahmmostafakamal.com/"> <img class="img-responsive" src="assets/images/banners/Dr-Mostafa-Kamal.jpg" alt="Dr. AHM Mostafa Kamal"></a> </div>
              </div>
            </div>
            <div class="col-md-5 col-sm-5">
              <div class="wide-banner cnt-strip">
                <div class="image"> <a href="http://masudalireza.com/"><img class="img-responsive" src="assets/images/banners/ad.jpg" alt="Md. Masud Ali Reza"></a></div>
              </div>
            </div>
          </div>
        </div>
      
        <!-- BANNER : END -->
        
        <!-- Leather Products -->
       
        <section class="section featured-product wow fadeInUp">
          <h3 class="section-title">Multi-functional Organizer </h3>
          <div class="owl-carousel home-owl-carousel custom-carousel owl-theme outer-top-xs">
            
            <?php
              $getGpd = $pd-> getMultiProduct();
                if($getGpd){
                  while ($result = $getGpd->fetch_assoc()){
            ?>
            <div class="item item-carousel">
              <div class="products">
                <div class="product">
                  <div class="product-image">
                    <div class="image"> 
                      <a href="detail.php?proid=<?php echo $result['productId']; ?>"><img src="admin/<?php echo $result['image']; ?>" alt="<?php echo $result['productName']; ?>"></a>
                    </div>                    
                    <div class="tag new"><span>new</span></div>
                  </div>
                  
                  <div class="product-info text-left">
                    <h3 class="name"><a href="detail.php?proid=<?php echo $result['productId']; ?>"><?php echo $result['productName']; ?></a></h3>
                    <div class="rating rateit-small"></div>
                    <div class="description"></div>
                    <div class="product-price"> <span class="price">Tk. <?php echo $result['price']; ?> </span> <span class="price-before-discount"></span> </div>                    
                  </div>
                  <div class="cart clearfix animate-effect">
                    <div class="action">
                      <ul class="list-unstyled">                       
                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 

                        <li class="lnk wishlist">
							  <?php $id=$result['productId']; ?>
							  <?php 
							  echo"<a href='quick_view.php?pro_id=".$id."' data-toggle='modal' data-target='#Modal_QV' data-id='".$id."'><i class='fa fa-eye'></i><span class='tooltipp'></span></a>";
							  ?>				  
							  </li>
                        
                        </li>
                        <li class="lnk"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                      </ul>
                    </div>
                  </div>
                </div>                
              </div>
            </div>
            <?php }} ?>
          </div> 
        </section> 
        <!-- end of Leather Products -->
        
        <!--  Health & Beauty -->
        <!--
        <section class="section featured-product wow fadeInUp">
          <h3 class="section-title">Health & Beauty</h3>
          <div class="owl-carousel home-owl-carousel custom-carousel owl-theme outer-top-xs">
            
            <?php
              $getHBpd = $pd-> getBeautyProduct();
                if($getHBpd){
                  while ($result = $getHBpd->fetch_assoc()){
            ?>
            <div class="item item-carousel">
              <div class="products">
                <div class="product">
                  <div class="product-image">
                    <div class="image"> 
                      <a href="detail.php?proid=<?php echo $result['productId']; ?>"><img src="admin/<?php echo $result['image']; ?>"></a>
                    </div>                    
                    <div class="tag new"><span>new</span></div>
                  </div>
                  
                  <div class="product-info text-left">
                    <h3 class="name"><a href="detail.php?proid=<?php echo $result['productId']; ?>"><?php echo $result['productName']; ?></a></h3>
                    <div class="rating rateit-small"></div>
                    <div class="description"></div>
                    <div class="product-price"> <span class="price">Tk. <?php echo $result['price']; ?> </span> <span class="price-before-discount"></span> </div>                    
                  </div>
                  <div class="cart clearfix animate-effect">
                    <div class="action">
                      <ul class="list-unstyled">                       
                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 

                        <li class="lnk wishlist">
							  <?php $id=$result['productId']; ?>
							  <?php 
							  echo"<a href='quick_view.php?pro_id=".$id."' data-toggle='modal' data-target='#Modal_QV' data-id='".$id."'><i class='fa fa-eye'></i><span class='tooltipp'></span></a>";
							  ?>				  
							  </li>
                        
                        </li>
                        <li class="lnk"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                      </ul>
                    </div>
                  </div>
                </div>                
              </div>
            </div>
            <?php }} ?>
          </div> 
        </section> 
		-->
        <!-- end of Health & Beauty -->

        <!-- FEATURED PRODUCTS -->
        <!--
        <section class="section featured-product wow fadeInUp">
          <h3 class="section-title">Featured products</h3>
          <div class="owl-carousel home-owl-carousel custom-carousel owl-theme outer-top-xs">
            
            <?php
              $getFpd = $pd-> getFeaturedProduct();
                if($getFpd){
                  while ($result = $getFpd->fetch_assoc()){
            ?>
            <div class="item item-carousel">
              <div class="products">
                <div class="product">
                  <div class="product-image">
                    <div class="image"> 
                      <a href="details.php?proid=<?php echo $result['productId']; ?>"><img src="admin/<?php echo $result['image']; ?>"></a>
                    </div>                    
                    <div class="tag new"><span>new</span></div>
                  </div>
                  
                  <div class="product-info text-left">
                    <h3 class="name"><a href="detail.php?proid=<?php echo $result['productId']; ?>"><?php echo $result['productName']; ?></a></h3>
                    <div class="rating rateit-small"></div>
                    <div class="description"></div>
                    <div class="product-price"> <span class="price">Tk. <?php echo $result['price']; ?> </span> <span class="price-before-discount">Tk. 800</span> </div>                    
                  </div>
                  <div class="cart clearfix animate-effect">
                    <div class="action">
                      <ul class="list-unstyled">                       
                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 

                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> 
                        </li>
                        
                        </li>
                        <li class="lnk"> <a class="add-to-cart" href="detail.php?proid=<?php echo $result['productId']; ?>&action=" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                      </ul>
                    </div>
                  </div>
                </div>                
              </div>
            </div>
            <?php }} ?>
          </div> 
        </section> 
        -->
        <!-- end of test featured -->
        
        
         
        
        <!-- POPULER PRODUCTS -->
        <section class="section wow fadeInUp new-arriavls">
          <h3 class="section-title">Popular Items</h3>
          <?php include ('popular.php'); ?>
        </section>
        <!-- POPULER PRODUCTS : END --> 
        <!-- CATEGORY -->
        <?php include('catagories.php'); ?>        
        <!-- CATEGORIES : END -->
      </div>
      <!-- CONTENT : END --> 
      
    <h1><font color="#f3f3f3">Online Shopping bd</font></h1>
    <h2><font color="#f3f3f3">Online Shopping bd</font></h2>
    <h3><font color="#f3f3f3">Online Shopping bd</font></h3>
    <h4><font color="#f3f3f3">Online Shopping bd</font></h4>
    <h5><font color="#f3f3f3">Online Shopping bd</font></h5>
    <h6><font color="#f3f3f3">Online Shopping bd</font></h6>
    </div>
    <!-- BRANDS CAROUSEL -->

    <?php //include('inc/brand_slider.php'); ?>

    <!-- BRANDS CAROUSEL : END --> 
  </div>
  <!-- /.container --> 
</div>
<!-- /#top-banner-and-menu --> 

<!-- FOOTER -->
<?php include('inc/footer.php'); ?>
<!-- FOOTER : END --> 

<!-- JavaScripts placed at the end of the document so the pages load faster --> 
<?php include('inc/java_file.php'); ?>
<div class="modal fade" id="Modal_QV" role="dialog">
    <div class="modal-dialog">													
    <!-- Modal content-->
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>                              
            </div>
            <div class="modal-body">
            <?php
                include "quick_view.php";    
            ?>          
            </div>                            
        </div>													
    </div>
</div>
</body>
</html>