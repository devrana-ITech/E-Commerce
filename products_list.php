<div class="best-deal wow fadeInUp outer-bottom-xs">
          <h3 class="section-title">Categories</h3>
          <div class="sidebar-widget-body outer-top-xs">
            <div class="owl-carousel best-seller custom-carousel owl-theme outer-top-xs">
              <?php
              $sql_p="select * from tbl_product ORDER BY productId DESC";
              //$sql_s="select * from tbl_product where type='3' ORDER BY productId DESC";
              $res_p=mysqli_query($conn, $sql_p);
              while($row_p=mysqli_fetch_array($res_p)){
                $pname=$row_p['productName'];
                //echo $pname;
              ?>
              <div class="item">
                <div class="products best-product">                  
                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>detail.php?MasterKey=21"> 
                              <img src="<?php echo $baseref; ?>admin/<?php echo $row_p['image']; ?>"" alt="Health & Beauty"> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>detail.php?MasterKey=21">
                              <?php echo $pname['0']; ?></a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price"></span> Tk. <?php echo $row_p['price']; ?> </div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>detail.php?MasterKey=8"> <img src="<?php echo $baseref; ?>admin/<?php echo $row_p['image']; ?>" alt="Watch"> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>detail.php?MasterKey=8">
                              <?php echo $pname['1']; ?>
                            </a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div>
                    </div>                    
                  </div>

                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>detail.php?MasterKey=8"> <img src="<?php echo $baseref; ?>admin/<?php echo $row_p['image']; ?>" alt="Watch"> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>detail.php?MasterKey=8">
                              <?php echo $pname['2']; ?>
                            </a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div>
                    </div>                    
                  </div>

                </div>
              </div>
            <?php } ?>
              <!--
              <div class="item">
                <div class="products best-product">
                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>productsAll.php?MasterKey=8"> <img src="assets/images/products/category/shoe.jpg" alt="Watch"> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>productsAll.php?MasterKey=21">Shoes</a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div> 
                    </div>                    
                  </div>

                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>productsAll.php?MasterKey=17"> <img src="assets/images/products/p23.jpg" alt=""> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>productsAll.php?MasterKey=17">Electronics Devices</a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div class="item">
                <div class="products best-product">
                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>productsAll.php?MasterKey=17"> <img src="assets/images/products/category/mens.jpg" alt="Men's Fashion"> </a> </div>
                          </div> 
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>productsAll.php?MasterKey=17">Men's Fashion</a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div> 
                      </div>
                    </div>
                    
                  </div>
                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>productsAll.php?MasterKey=4"> <img src="assets/images/products/category/womens.jpg" alt="Women's Fashion"> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>productsAll.php?MasterKey=4">Women's Fashion</a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div>
                    </div>                    
                  </div>
                </div>
              </div>

              
              <div class="item">
                <div class="products best-product">
                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>productsAll.php?MasterKey=22"> <img src="assets/images/products/category/p32.jpg" alt=""> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>productsAll.php?MasterKey=22">Home & Lifestyle</a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div>
                    </div>
                    
                  </div>
                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> <a href="<?php echo $baseref; ?>productsAll.php?MasterKey=23"> <img src="assets/images/products/category/p33.jpg" alt=""> </a> </div>
                          </div>
                        </div>
                        <div class="col2 col-xs-7">
                          <div class="product-info">
                            <h3 class="name"><a href="<?php echo $baseref; ?>productsAll.php?MasterKey=23">Babies and Toys</a></h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> <span class="price">  </span> </div>
                          </div>
                        </div>
                      </div>
                    </div>                    
                  </div>
                </div>
              </div>
            -->
            </div>
          </div>
        </div>
       