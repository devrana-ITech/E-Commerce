<div class="sidebar-widget outer-bottom-small wow fadeInUp">
          <h3 class="section-title">Special Offer</h3>
          <div class="sidebar-widget-body outer-top-xs">
            <div class="owl-carousel sidebar-carousel special-offer custom-carousel owl-theme outer-top-xs">
<?php
$sql_s="select * from tbl_product where type='3' ORDER BY productId DESC";
$res_s=mysqli_query($conn, $sql_s);
while($row_s=mysqli_fetch_array($res_s)){
?>
              <div class="item">
                <div class="products special-product">

                  <div class="product">
                    <div class="product-micro">
                      <div class="row product-micro-row">
                        <div class="col col-xs-5">
                          <div class="product-image">
                            <div class="image"> 
                              <a href="#"> 
                                <img src="admin/<?php echo $row_s['image']; ?>" alt="<?php echo $row_s['productName']; ?>"> 
                              </a> 
                            </div>
                          </div>
                        </div>
                        <div class="col col-xs-7">
                          <div class="product-info">
                            <h3 class="name">
                              <a href="detail.php?proid=<?php echo $row_s['productId']; ?>" >
                              <?php echo $row_s['productName']; ?>                                
                              </a>
                            </h3>
                            <div class="rating rateit-small"></div>
                            <div class="product-price"> 
                              <span class="price"> 
                                Tk. <?php echo $row_s['price']; ?> 
                              </span> 
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>                    
                  </div> 
                </div>
              </div>
<?php
}
?>
            </div>
          </div>
</div>
          