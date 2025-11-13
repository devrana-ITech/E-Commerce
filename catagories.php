<div class="best-deal wow fadeInUp outer-bottom-xs">
          <h3 class="section-title">Categories</h3>
          <div class="sidebar-widget-body outer-top-xs">
            <div class="owl-carousel best-seller custom-carousel owl-theme outer-top-xs">
			
			<?php
			$nsql="select distinct catName, catId from tbl_category order by catName ASC ";
			$nre=mysqli_query($conn, $nsql);
			while($nrw=mysqli_fetch_array($nre)){
			?>
              <div class="item">
                <div class="products best-product">
                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <!--<div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>all-pro-cat.php?MasterKey=30"> <img src="assets/images/products/category/p31.jpg" alt="Health & Beauty"> </a> </div>
                          </div>
                        </div>
						-->
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>all-pro-cat.php?f_action=cat&action=&cid=<?php echo $nrw[1]?>&MasterKey=<?php echo $nrw[1]?>"><b><?php echo $nrw['catName'];?></b></a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price"></span> </div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>

                 <!--<div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>all-pro-cat.php?MasterKey=8"> <img src="assets/images/products/category/watch.jpg" alt="Watch"> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>all-pro-cat.php?MasterKey=12">Watch</a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div>
                    </div>	
                  </div>
				  -->
                </div>
              </div>

			<?php } ?>
             
			  
			  
			  
			  
              </div>
            </div>
          </div>
        </div>
       