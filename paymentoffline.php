<?php include('inc/header.php'); ?>
<?php include('config/db.php'); ?>
<?php
$login = Session::get("cuslogin");
if($login==false){
    echo " <script> window.location='login.php' </script> ";
    
}
?>
<?php
	if(isset($_GET['orderid']) && $_GET['orderid']=='order'){
		$cmrId = Session::get("cmrId");
		$insertOrder =$ct->orderProduct($cmrId);
		$delData = $ct->delCustomerCart();
		//header("location:success.php");
		echo " <script> window.location='success.php' </script> ";
	}
?>

<?php
	if (isset($_GET['delpro'])){
		$delId      = preg_replace('/[^-a-zA-Z0-9_]/','',$_GET['delpro']);
		$delProduct = $ct -> delProductByCart($delId);
	}
?>
<?php 
    if($_SERVER['REQUEST_METHOD']=='POST')
    {
    	$cartId      = $_POST['cartId'];
        $quantity    = $_POST['quantity'];
        $updateCart  = $ct->updateCartQuantity($cartId, $quantity);
        if($quantity<=0){
        	$delProduct = $ct -> delProductByCart($cartId);
        }
    }
?>
<?php
	if(!isset($_GET['id'])){
		echo "<meta http-equiv='refresh' content='0;URL=?id=live'>";
	}
?>
<?php include ('nav/nav_top.php'); ?>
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
					
			<a href="#"><i>Home</i></a>  / <a href="#"><i>Payment Offline</i></a>			
		</div><!-- /.breadcrumb-inner -->
	</div>
	<!-- /.container -->
</div>
<!-- /.breadcrumb -->

<!-- customer info -->
<div class="body-content outer-top-xs">
	<div class="container">
		<div class="row ">
			<div class="shopping-cart">
				
					<h3>Customer Information</h3>
					<?php
						$id      = Session::get("cmrId");
						$getData = $cmr->getCustomerData($id);
						$result = $getData->fetch_assoc()
					?> 
					<table class="tblone" style="font-family:Kreon; font-size:12pt; width:50%; border:1px solid #ddd">
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Name</th><th width="2%" align="center">:</th>
								<th width="53%"><?php echo $result['name']; ?></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Phone/ Mobile</th><th width="2%" align="center">:</th>
								<th width="53%"><?php echo $result['phone']; ?></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Email</th><th width="2%" align="center">:</th>
								<th width="53%"><?php echo $result['email']; ?></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Address</th><th width="2%" align="center">:</th>
								<th width="53%"><?php echo $result['address']; ?></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">City</th><th width="2%" align="center">:</th>
								<th width="53%"><?php echo $result['city']; ?></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Zipcode</th><th width="2%" align="center">:</th>
								<th width="53%"><?php echo $result['zip']; ?></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Country</th><th width="2%" align="center">:</th>
								<th width="53%"><?php echo $result['country']; ?></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="100%" colspan="4" align="center">
									<a href="editprofile.php" class="btn btn-primary checkout-btn pull-right outer-right-xs">UPDATE PROFILE</a>
								</th>
							</tr>
					</table>				
			</div>
		</div>
	</div>
</div>
<!--end of customer info -->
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
								$getPro = $ct -> getCartProduct(); 
								if($getPro){
									$i = 0;
									$sum = 0;
									$qty = 0;
									while($result=$getPro->fetch_assoc()){
									$i++;								
							?>
							<tr style="border-bottom:1px solid #ddd">
								<td><?php echo $i ; ?></td>
								<td><?php echo $fm->textShorten($result['productName'], 25); ?></td>
								<td class="cart-image"><img src="admin/<?php echo $result['image']; ?>" ></td>
								<td align="center"><?php echo $result['price']; ?></td>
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
							-->
							<tr style="border-bottom:1px solid #ddd">
								<th>Delivery Charge in Dhaka City :</th>
								<td style="border-left:1px solid #ddd">&nbsp;TK. 
									&nbsp;&nbsp;&nbsp;45
								</td>
							</tr>
							<tr style="border-bottom:1px solid #ddd">
								<th>Grand Total with Tk. 45 (Delivery Charge in Dhaka City):</th>
								<td style="border-left:1px solid #ddd">&nbsp;TK. 
									<?php										
										$gtotal_1 = $gtotal + 45;
										echo $gtotal_1;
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
								<a href="?orderid=order" class="btn btn-primary checkout-btn pull-right outer-right-xs">ORDER NOW</a>
							</span>
						</div>
						<!-- /.shopping-cart-btn -->
					</td>
				</tr>
			</tfoot>
			
		</table><!-- /table -->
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
<!-- /.body-content -->

<!-- FOOTER -->
<?php include('inc/footer.php'); ?>
<!-- FOOTER : END --> 

<!-- JavaScripts placed at the end of the document so the pages load faster --> 
<?php include('inc/java_file.php'); ?>
</body>
</html>