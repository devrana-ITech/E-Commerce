<?php include('inc/header.php'); ?>
<?php include('config/db.php'); ?>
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
							-->
							<tr style="border-bottom:1px solid #ddd">
								<th>Grand Total :</th>
								<td style="border-left:1px solid #ddd">&nbsp;TK. 
									<?php
										//$vat = $sum * 0.1;
										$vat=0;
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
								<a href="checkout.php?f_action=" class="btn btn-primary checkout-btn pull-right outer-right-xs">PROCCED TO CHEKOUT</a>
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
