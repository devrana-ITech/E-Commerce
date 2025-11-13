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
if(isset($_REQUEST['orderid'])){
		$orderid=$_REQUEST['orderid'];
	}
	
	if($_SERVER['REQUEST_METHOD']=='POST' && $orderid=='orderon'){
		$cmrId = Session::get("cmrId");
		$insertOrder =$ct->orderProducton($cmrId);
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
					
			<a href="#"><i>Home</i></a>  / <a href="#"><i>Payment Online</i></a>			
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
					<form name="orderon" action="" method="post">
					<table class="tblone" style="font-family:Kreon; font-size:12pt; width:100%; border:1px solid #ddd">
					    <b><?php echo $result['name']; ?></b>
							<!--<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%"></th><th width="2%" align="center">:</th>
								<input type="hidden" name="email" value="<?php echo $result['email']; ?>">
								
								<th width="53%"><input type="hidden" name="cusName" value="<?php echo $result['name']; ?>" class="form-control unicase-form-control text-input">
								
								</th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Bank Account</th><th width="2%" align="center">:</th>
								<th width="53%">									
									<input type="text" name="bankAC" placeholder="Bank Account" class="form-control unicase-form-control text-input" required>	
								</th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">CVV</th><th width="2%" align="center">:</th>
								<th width="53%"><input type="text" name="cvv" placeholder="CVV" class="form-control unicase-form-control text-input" required></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Expiry Date</th><th width="2%" align="center">:</th>
								<th width="53%"><input type="text" name="exp_date" placeholder="Expriry Date, Like MM/YY" class="form-control unicase-form-control text-input" required></th>
							</tr>
							<tr style="border:1px solid #ddd; height:25px">
								<th width="100%" colspan="4" style="text-align:center"><font color="red">Please bKash your Total money with the following Number: 01757118848 and place your order now</font></th>
								
							</tr>
							
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%"><?php echo $result['name']; ?></th><th width="2%" align="center"></th>
								<th width="53%"><input type="hidden" name="orderid" value="orderon">
								<input type="submit" value="PLACE YOUR ORDER" class="btn btn-primary checkout-btn pull-right outer-right-xs"></th>
							</tr>
							-->
														
					</table>
					<!--</form>			-->	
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
							<?php 
								$chk_t= $result['productId']; 
								//echo $chk_t;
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
							<tr style="border-bottom:1px solid #ddd">
								<th>Shipment Charge (In Dhaka City) : </th>
								<td style="border-left:1px solid #ddd">&nbsp;Tk. 60</td>
							</tr>
							<tr style="border-bottom:1px solid #ddd">
								<th>Grand Total :</th>
								<td style="border-left:1px solid #ddd">&nbsp;TK. 
									<?php
										//$vat = $sum * 60;
										$gtotal = $sum + 60;
										echo $gtotal;
									?>
									
									<?php 
									$chk_type="select type from tbl_product where productId='$chk_t'";
									$chk_res=mysqli_query($conn, $chk_type);
									while($chk_row=mysqli_fetch_array($chk_res)){
									    $chk_type=$chk_row[0];
									}
									//echo $chk_type; 
									?>
								</td>
							</tr>
							<?php
							    if($chk_type=='5'){
							?>
							<tr><td colspan="2"><font color="red"><b><font color="green">Cash on Delivery</font> for this product(s), place your order now</b></font></td></tr>
							<?php }else{ ?>
							<tr><td colspan="2"><font color="red"><b>Please bKash your Total money with the following Number: 01734469060 or <font color="green">Cash on Delivery</font>, place your order now</b></font></td></tr>
							<?php } ?>
					   </table>
					   <!--<table class="table">
			
        			<tfoot>
        				<tr>
        					<td colspan="7">
        						<div class="shopping-cart-btn">
        							<span class="">
        								<a href="index.php" class="btn btn-upper btn-primary outer-left-xs">Continue Shopping</a>
        							        <form name="orderon" action="" method="post">
        							            	<input type="hidden" name="email" value="<?php echo $result['email']; ?>">
        							            	<input type="hidden" name="cusName" value="<?php echo $result['name']; ?>" class="form-control unicase-form-control text-input">
        							        <input type="submit" value="PLACE YOUR ORDER" class="btn btn-primary checkout-btn pull-right outer-right-xs">
        							        </form>
        							         
        								
        							</span>
        						</div>
        						
        					</td>
        				</tr>
        			</tfoot>			
        		</table>
		        -->
					   <?php
					   	}else{
					   		//echo'Cart Empty! Please shop now.';
					   		header("location:index.php");
					   	}
					   ?>
		
	</div>
	</div>
</div>
<div class="container">
		<div class="row ">
			<div class="shopping-cart">
				
					
					<?php
						$id      = Session::get("cmrId");
						$getData = $cmr->getCustomerData($id);
						$result = $getData->fetch_assoc()
					?> 
					<form name="orderon" action="" method="post">
					<table class="tblone" style="font-family:Kreon; font-size:12pt; width:100%; border:0px solid #ddd">
							<!--<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%"></th><th width="2%" align="center">:</th>
								<input type="hidden" name="email" value="<?php echo $result['email']; ?>">
								
								<th width="53%"><input type="hidden" name="cusName" value="<?php echo $result['name']; ?>" class="form-control unicase-form-control text-input">
								
								</th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Bank Account</th><th width="2%" align="center">:</th>
								<th width="53%">									
									<input type="text" name="bankAC" placeholder="Bank Account" class="form-control unicase-form-control text-input" required>	
								</th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">CVV</th><th width="2%" align="center">:</th>
								<th width="53%"><input type="text" name="cvv" placeholder="CVV" class="form-control unicase-form-control text-input" required></th>
							</tr>
							<tr><td height="2px" bgcolor="#fff" colspan="3"></td></tr>
							<tr style="background-color:#ddd; height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%">Expiry Date</th><th width="2%" align="center">:</th>
								<th width="53%"><input type="text" name="exp_date" placeholder="Expriry Date, Like MM/YY" class="form-control unicase-form-control text-input" required></th>
							</tr>
							<tr style="border:1px solid #ddd; height:25px">
								<th width="100%" colspan="4" style="text-align:center"><font color="red">Please bKash your Total money with the following Number: 01757118848 and place your order now</font></th>
								
							</tr>
							-->
							<tr style="height:25px">
								<th width="5%">&nbsp;</th>
								<th width="40%"><a href="index.php" class="btn btn-upper btn-primary outer-left-xs">Continue Shopping</a></th>
								<th width="53%"><input type="hidden" name="orderid" value="orderon">
								<input type="submit" value="PLACE YOUR ORDER" class="btn btn-primary checkout-btn pull-right outer-right-xs"></th>
							</tr>
							
														
					</table>
					</form>	
			</div>
		</div>
	</div>
	
</div>

</div>

</div> 

</div>

</div>

<!-- FOOTER -->
<?php include('inc/footer.php'); ?>
<!-- FOOTER : END --> 

<!-- JavaScripts placed at the end of the document so the pages load faster --> 
<?php include('inc/java_file.php'); ?>
</body>
</html>