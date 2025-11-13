<?php include'../config/db.php'; ?>
<?php
session_start(); 
	if(!isset($_GET['id'])){
		echo "<meta http-equiv='refresh' content='0;URL=?id=live'>";
	}
?>
<?php //include ('../nav/nav_top.php'); ?>
<?php include ('top.php'); ?>
</header>
<div class="breadcrumb">
	<div class="container">
		<div class="breadcrumb-inner">
			<ul></ul>
			<?php
			    if(isset($updateCart)){
			    	echo $updateCart;
			    }
			    if(isset($delProduct)){
			    	echo $delProduct;
			    }
			?>
					
			<a href="#"><i>Home</i></a>  / <a href="#"><i>Shopping Cart</i></a>			
		</div><!-- /.breadcrumb-inner -->
	</div><!-- /.container -->
</div><!-- /.breadcrumb -->
<div class="body-content outer-top-xs">
	<div class="container">
		<div class="row ">
			<div class="shopping-cart">
				<div class="shopping-cart-table ">
	<div class="table-responsive">
		<table class="tblone" style="font-family:Kreon">
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;Serial</th>
								<th width="20%">Product Name</th>
								<th width="10%">Image</th>
								<th width="15%" style="text-align:center">Price</th>
								<th width="20%">Quantity</th>
								<th width="15%">Total Price</th>
								<th width="10%">Action</th>
							</tr>
							<tr><td colspan="7" style="height:10px"></td></tr>
							<?php
								$getPro="select * from tbl_order where cmrId='$id'";
								$res=mysqli_query($conn, $getPro);
								//$getPro = $ct -> getCartProduct(); 
								if($res){
									$i = 0;
									$sum = 0;
									$qty = 0;
									while($result=$res->fetch_assoc()){
									$i++;								
							?>
							<tr style="border-bottom:1px solid #ddd">
								<td><?php echo $i ; ?></td>
								<td><?php echo $result['productName']; ?></td>
								<td class="cart-image"><img src="../admin/<?php echo $result['image']; ?>" height="120px"></td>
								<td align="center"><?php echo $result['price']; ?></td>
								<td>
								<?php
								$pid=$result['productId'];
								$squery = "SELECT * FROM tbl_order WHERE productId='$pid'";
								//var_dump($squery);
								$getData1 = mysqli_query($conn, $squery);
								?>
									<form action="" method="post">
										<input type="hidden" name="cartId" value="<?php //echo $getData1['cartId']; ?>"/>
										<input type="number" name="quantity" value="<?php echo $result['quantity']; ?>"/>
										<input type="submit" name="submit" value="Update"/>
									</form>
								</td>
								<td>
									<?php 
										$total = $result['price'] * $result['quantity'];
										echo $total; 
									?>									
								</td>
								<td class="romove-item"><a onclick="return confirm('Are you sure to Delete?');" href="?delpro=<?php echo $result['cartId']; ?>" title="cancel" class="icon"><i class="fa fa-trash-o"></i></a></td>
								<!--
								<td><a onclick="return confirm('Are you sure to Delete?');" href="?delpro=<?php echo $result['cartId']; ?>">X</a>
								</td>
								-->
							</tr>
						<?php 
							$qty = $qty + $result['quantity'];
							$sum = $sum + $total;
							Session::set("qty", $qty);
							Session::set("sum", $sum);
						?>
						<?php } } ?>
						</table>
						<?php
							$getData = $ct->checkCartTable();
									if($getData){
						?>
						<table style="float:right;text-align:left;font-family:Kreon;" width="40%">
							<tr style="border-bottom:1px solid #ddd">
								<th>Sub Total : </th>
								<td style="border-left:1px solid #ddd">&nbsp;Tk. <?php echo $sum; ?></td>
							</tr>
							<!--
							<tr style="border-bottom:1px solid #ddd">
								<th>VAT : </th>
								<td style="border-left:1px solid #ddd">&nbsp;10%</td>
							</tr>
							-->
							<tr style="border-bottom:1px solid #ddd">
								<th>Grand Total :</th>
								<td style="border-left:1px solid #ddd">&nbsp;TK. 
									<?php
										//$vat = $sum * 0.1;
										$gtotal = $sum + $vat;
										echo $gtotal;
									?>
								</td>
							</tr>
					   </table>
					   <?php
					   	}else{
					   		//echo'Cart Empty! Please shop now.';
					   		header("location:index.php");
					   	}
					   ?>
		<table class="table">			
			<tfoot>
				<tr>
					<td colspan="7">
						<div class="shopping-cart-btn">
							<span class="">
								<a href="index.php" class="btn btn-upper btn-primary outer-left-xs">Continue Shopping</a>
								<a href="checkout.php" class="btn btn-primary checkout-btn pull-right outer-right-xs">PROCCED TO CHEKOUT</a>
							</span>
						</div>
						<!-- /.shopping-cart-btn -->
					</td>
				</tr>
			</tfoot>
			
		</table>
		
		<!-- /table -->
	</div>
</div>
<!-- /.shopping-cart-table -->

</div>
<!-- /.shopping-cart -->
</div> 
<!-- /.row -->	
</div>
<!-- /.container -->
</div>
<div class="body-content">
	<div class="container">
		<div class="checkout-box ">
			<div class="row">
				<div class="col-md-8">
					<div class="panel-group checkout-steps" id="accordion">
					<h2>Your Cart</h2>
			    	<?php
			    		if(isset($updateCart)){
			    			echo $updateCart;
			    		}
			    		if(isset($delProduct)){
			    			echo $delProduct;
			    		}
			    	?>
					<table class="tblone" style="width:80%">
							<tr>
								<th width="5%">Serial</th>
								<th width="30%">Product Name</th>
								<th width="10%">Image</th>
								<th width="15%">Price</th>
								<th width="15%">Quantity</th>
								<th width="15%">Total Price</th>
								<th width="10%">Action</th>
							</tr>
							<?php
								$getPro = $ct -> getCartProduct(); 
								if($getPro){
									$i = 0;
									$sum = 0;
									$qty = 0;
									while($result=$getPro->fetch_assoc()){
									$i++;								
							?>
							<tr>
								<td><?php echo $i ; ?></td>
								<td><?php echo $result['productName']; ?></td>
								<td><img src="admin/<?php echo $result['image']; ?>" height="120px"></td>
								<td><?php echo $result['price']; ?></td>
								<td>
									<form action="" method="post">
										<input type="hidden" name="cartId" value="<?php echo $result['cartId']; ?>"/>
										<input type="number" name="quantity" value="<?php echo $result['quantity']; ?>"/>
										<input type="submit" name="submit" value="Update"/>
									</form>
								</td>
								<td>
									<?php 
										$total = $result['price'] * $result['quantity'];
										echo $total; 
									?>									
								</td>
								<td><a onclick="return confirm('Are you sure to Delete?');" href="?delpro=<?php echo $result['cartId']; ?>">X</a></td>
							</tr>
						<?php 
							$qty = $qty + $result['quantity'];
							$sum = $sum + $total;
							Session::set("qty", $qty);
							Session::set("sum", $sum);
						?>
						<?php } } ?>
						</table>
					</div>
				</div>
				<div class="col-md-4">
				<?php
							$getData = $ct->checkCartTable();
									if($getData){
						?>
						<table style="float:right;text-align:left; border:1px solid #ddd" width="90%">
						<tr><td style="height:150px"></td></tr>
							<tr>
								<th>Sub Total : </th>
								<td>Tk. <?php echo $sum; ?></td>
							</tr>
							<tr>
								<th>VAT : </th>
								<td>10%</td>
							</tr>
							<tr>
								<th>Grand Total :</th>
								<td>TK. 
									<?php
										$vat = $sum * 0.1;
										$gtotal = $sum + $vat;
										echo $gtotal;
									?>
								</td>
							</tr>
					   </table>
					   <?php
					   	}else{
					   		//echo'Cart Empty! Please shop now.';
					   		header("location:index.php");
					   	}
					   ?>
					   <table class="table">			
			<tfoot>
				<tr>
					<td colspan="7">
						<div class="shopping-cart-btn">
							<span class="">
								<a href="index.php" class="btn btn-upper btn-primary outer-left-xs">Continue Shopping</a>
								<a href="checkout.php" class="btn btn-primary checkout-btn pull-right outer-right-xs">PROCCED TO CHEKOUT</a>
							</span>
						</div>
						<!-- /.shopping-cart-btn -->
					</td>
				</tr>
			</tfoot>
			
		</table>
				</div>
			</div>
		</div>
	</div>
</div>
					
 <div class="main">
    <div class="content" >
    	<div class="cartoption">		
			<div class="cartpage">
			    	<h2>Your Cart</h2>
			    	<?php
			    		if(isset($updateCart)){
			    			echo $updateCart;
			    		}
			    		if(isset($delProduct)){
			    			echo $delProduct;
			    		}
			    	?>
			    	<table style="width:100%; backgrouhd-color:#fff"><tr><td style="text-align:center;width:"70%">
						<table class="tblone" style="width:80%">
							<tr>
								<th width="5%">Serial</th>
								<th width="30%">Product Name</th>
								<th width="10%">Image</th>
								<th width="15%">Price</th>
								<th width="15%">Quantity</th>
								<th width="15%">Total Price</th>
								<th width="10%">Action</th>
							</tr>
							<?php
								$getPro = $ct -> getCartProduct(); 
								if($getPro){
									$i = 0;
									$sum = 0;
									$qty = 0;
									while($result=$getPro->fetch_assoc()){
									$i++;								
							?>
							<tr>
								<td><?php echo $i ; ?></td>
								<td><?php echo $result['productName']; ?></td>
								<td><img src="admin/<?php echo $result['image']; ?>" height="120px"></td>
								<td><?php echo $result['price']; ?></td>
								<td>
									<form action="" method="post">
										<input type="hidden" name="cartId" value="<?php echo $result['cartId']; ?>"/>
										<input type="number" name="quantity" value="<?php echo $result['quantity']; ?>"/>
										<input type="submit" name="submit" value="Update"/>
									</form>
								</td>
								<td>
									<?php 
										$total = $result['price'] * $result['quantity'];
										echo $total; 
									?>									
								</td>
								<td><a onclick="return confirm('Are you sure to Delete?');" href="?delpro=<?php echo $result['cartId']; ?>">X</a></td>
							</tr>
						<?php 
							$qty = $qty + $result['quantity'];
							$sum = $sum + $total;
							Session::set("qty", $qty);
							Session::set("sum", $sum);
						?>
						<?php } } ?>
						</table>
						</td>
						<td width="30%" align="center">
						<?php
							$getData = $ct->checkCartTable();
									if($getData){
						?>
						<table style="float:right;text-align:left;" width="90%">
							<tr>
								<th>Sub Total : </th>
								<td>Tk. <?php echo $sum; ?></td>
							</tr>
							<tr>
								<th>VAT : </th>
								<td>10%</td>
							</tr>
							<tr>
								<th>Grand Total :</th>
								<td>TK. 
									<?php
										$vat = $sum * 0.1;
										$gtotal = $sum + $vat;
										echo $gtotal;
									?>
								</td>
							</tr>
					   </table>
					   </td>
					   </tr>
					   </table>
					   <?php
					   	}else{
					   		//echo'Cart Empty! Please shop now.';
					   		header("location:index.php");
					   	}
					   ?>
		</div>
					<div class="shopping">
						<div class="shopleft">
							<a href="index.php"> <img src="images/shop.png" alt="" /></a>
						</div>
						<div class="shopright">
							<a href="payment.php"> <img src="images/check.png" alt="" /></a>
						</div>
					</div>
    	</div>  	
       <div class="clear"></div>
    </div>
 </div>
</div>
<?php
include('inc/footer.php');
?>