<div class="owl-carousel home-owl-carousel custom-carousel owl-theme outer-top-xs">
            
<?php
$sql_p="select * from tbl_product where type='4' ORDER BY productId DESC";
$res_p=mysqli_query($conn, $sql_p);
while($row_p=mysqli_fetch_array($res_p)){
?>
<div class="item item-carousel">
              <div class="products">
                <div class="product">
                
                  <div class="product-image">
                    <div class="image"> <a href="detail.php?proid=<?php echo $row_p['productId']; ?>"><img  src="admin/<?php echo $row_p['image']; ?>" alt="<?php echo $row_p['productName']; ?>"></a> </div>                    
                    <div class="tag new"><span>new</span></div>
                  </div>
                  <div class="product-info text-left">
                    <h3 class="name"><a href="detail.php"><?php echo $row_p['productName']; ?></a></h3>
                    <div class="rating rateit-small"></div>
                    <div class="description"></div>
                    <div class="product-price"> <span class="price"> TK. <?php echo $row_p['price']; ?> </span> <span class="price-before-discount">Tk. <?php echo $row_p['pricePre']; ?></span> </div>
                  </div>
                  <div class="cart clearfix animate-effect">
                    <div class="action">
                      <ul class="list-unstyled">
                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $row_p['productId']; ?>&action=" title="Add to Cart"> <i class="icon fa fa-shopping-cart"></i> </a> 

                        <li class="lnk wishlist"> <a class="add-to-cart" href="detail.php?proid=<?php echo $row_p['productId']; ?>&action=" title="Wishlist"> <i class="icon fa fa-heart"></i> </a> 
                        </li>
                        
                        </li>
                        <li class="lnk"> <a class="add-to-cart" href="detail.php?proid=<?php echo $row_p['productId']; ?>&action=" title="Compare"> <i class="fa fa-signal" aria-hidden="true"></i> </a> </li>
                    </div>
 </div>
</div> 
              </div>
            </div>                 
                
<?php } ?>
</div>
           