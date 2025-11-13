<?php
if(isset($_REQUEST['pro_id'])){
	$id=$_REQUEST['pro_id'];
}
include ('config/db.php');
								$product_query_4 = "SELECT * FROM tbl_product WHERE productId='$id'";
						//echo $product_query_4;
								$run_query_4 = mysqli_query($conn,$product_query_4);
								if(mysqli_num_rows($run_query_4) > 0){

									while($row_4 = mysqli_fetch_array($run_query_4)){
										$prname    = $row_4['productName'];
										$image   = $row_4['image'];
										$cid = $row_4['catId'];
										$body = $row_4['body'];
										$price = $row_4['price'];
										$pro_price4_1 = $row_4["pricePre"];
								}
								}
								$csql="select catName from tbl_category where catId='$cid'";
								//echo $csql;
								$cres=mysqli_query($conn,$csql);
								while($rw=mysqli_fetch_array($cres)){
									$cname=$rw[0];
								}
								?>
<div class="modal-content">
  <div class="modal-header">  
	<button class="btn btn-default" data-dismiss="modal" aria-label="Close">X</button>
    <h2><?php echo $prname; ?></h2>
  </div>
  <div class="modal-body">
    <p align="center"><?php
	echo"<a href='product.php?p=$id'><img src='admin/$image' style='max-height: 360px;' alt='".$prname."'</a>";
	?>
	</p>
	<p align="justify"><?php echo $cname; ?></b></p>
    <p align="justify"><b>Tk. <?php echo $price; ?></b></p>
  </div>
  <div class="modal-footer">
    <h3><button pid='$id' id='product' class='btn btn-default' href='#'><i class='fa fa-shopping-cart'></i> add to cart</button></h3>
  </div>
</div>