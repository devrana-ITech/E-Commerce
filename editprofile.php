<?php include('inc/header.php'); ?>
<?php
$login = Session::get("cuslogin");
if($login==false){
    header("location:login.php");
}
?>
<?php 
    $cmrId = Session::get("cmrId");    		
    if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['submit']))
    	{
        	$updateCmr=$cmr->customerUpdate($_POST, $cmrId);
    	}
?>
<?php include ('nav/nav_top.php'); ?>
</header>

<!-- ============================================== HEADER : END ============================================== -->
<div class="breadcrumb">
	<div class="container">
		<div class="breadcrumb-inner"><p></p>
			<i><a href="<php echo $baseref; ?>">Home</a> / Edit your Profile</i>
			<!--
			<ul class="list-inline list-unstyled">
				<li><a href="#">Home</a></li>
				<li class='active'>Order</li>
			</ul>
			-->
		</div><!-- /.breadcrumb-inner -->
	</div><!-- /.container -->
</div><!-- /.breadcrumb -->

<div class="body-content">
	<div class="container">
		<div class="checkout-box ">
			<div class="row">
				<div class="col-md-8">
					<div class="panel-group checkout-steps" id="accordion">
						<!-- checkout-step-01  -->
<div class="panel panel-default checkout-step-01">	

					    <!-- checkout-step-01  -->
					  	<div class="panel panel-default checkout-step-02">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseTwo">
						         <?php
						    		$id      = Session::get("cmrId");
						    		$getData = $cmr->getCustomerData($id);
						    			if($getData){
						    				while($result = $getData->fetch_assoc()){
						    	?>
						    	<form action="" method="post">
						    		<table class="tblone" style="width:100%"><tr><td align="center">
								<table class="tblone">
									<?php if(isset($updateCmr)){
										echo "<tr><td colspan='2'>".$updateCmr."</h2></td></tr>";
									}
									?>
									
									<tr><td colspan="2"><h3>Update Profile Details</h3></td></tr>
									<tr>
										<td width="20%">Name</td>
										<td><input type="text" name="name" value="<?php echo $result['name']; ?>"></td>
									</tr>
									<tr>
										<td>Phone</td>
										<td><input type="text" name="phone" value="<?php echo $result['phone']; ?>"></td>
									</tr>
									<tr>
										<td>Email</td>
										<td><input type="text" name="email" value="<?php echo $result['email']; ?>"></td>
									</tr>
									<tr>
										<td>Address</td>
										<td><input type="text" name="address" value="<?php echo $result['address']; ?>"></td>
									</tr>
									<tr>
										<td>City</td>
										<td><input type="text" name="city" value="<?php echo $result['city']; ?>"></td>
									</tr>
									<tr>
										<td>Zip Code</td>
										<td><input type="text" name="zip" value="<?php echo $result['zip']; ?>"></td>
									</tr>
									<tr>
										<td>Country</td>
										<td><input type="text" name="country" value="<?php echo $result['country']; ?>"></td>
									</tr>
									<tr>
										<td></td>
										<td><input type="submit" name="submit" value="Update" class="btn btn-primary checkout-btn pull-right outer-right-xs"></td>
									</tr>
									<tr><td height="15px"></td></tr>
								</table>
								</td>
														</tr>
													</table>
							     </form>
								<?php } } ?>			        
						      </h4>
						    </div>
					  	</div>
					  	<!-- checkout-step-01  -->
						
					  </div>
					</div>
				</div>
<!-- checkout-step-05  -->
					  	
					
				
<div class="col-md-4">
<!-- checkout-progress-sidebar -->
<div class="checkout-progress-sidebar ">
	<div class="panel-group">
		<div class="panel panel-default">
			<div class="panel-heading">
		    	<h4 class="unicase-checkout-title">Your Checkout Progress</h4>
		    </div>
		    <div class="">
				<p align="justify">
					You agree, understand and acknowledge that the Site is an online platform that enables you to purchase products listed at the price indicated therein at any time from any location using a payment method of your choice. You further agree and acknowledge that we are only a facilitator and cannot be a party to or control in any manner any transactions on the Site or on a payment gateway as made available to you by an independent service provider. Accordingly, the contract of sale of products on the Site shall be a strictly bipartite contract between you and the sellers on our Site while the payment processing occurs between you, the service provider and in case of prepayments with electronic cards your issuer bank. Accordingly, the contract of payment on the Site shall be strictly a bipartite contract between you and the service provider as listed on our Site.
				</p>
			</div>
		</div>
	</div>
</div> 
<!-- checkout-progress-sidebar -->				
</div>
			
</div><!-- /.row -->
</div><!-- /.checkout-box -->
		
</div><!-- /.container -->
</div><!-- /.body-content -->
<!-- FOOTER -->
<?php include('inc/footer.php'); ?>
<!-- FOOTER : END --> 

<!-- JavaScripts placed at the end of the document so the pages load faster --> 
<?php include('inc/java_file.php'); ?>
</body>
</html>