<?php include('inc/header.php'); ?>
<?php
$login = Session::get("cuslogin");
if($login==''){
    header("location:login.php");
}
?>

<?php include ('nav/nav_top.php'); ?>
</header>

<!-- ============================================== HEADER : END ============================================== -->
<div class="breadcrumb">
	<div class="container">
		<div class="breadcrumb-inner"><p></p>
			<i><a href="<php echo $baseref; ?>">Home</a> / Your Profile</i>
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
						    				   $name= $result['name'];
						    	?>
						        </a>
						        <table class="tblone" style="width:100%"><tr><td align="center">
						        <table class="tblone" style="width:90%">
								<tr><td colspan="3"><h3>Your Profile Details</h3></td></tr>
								<tr>
									<td width="20%">Name</td>
									<td width="5%">:</td>
									<td><?php echo $name; ?></td>
								</tr>
								<tr>
									<td>Phone</td>
									<td>:</td>
									<td><?php echo $result['phone']; ?></td>
								</tr>
								<tr>
									<td>Email</td>
									<td>:</td>
									<td><?php echo $result['email']; ?></td>
								</tr>
								<tr>
									<td>Address</td>
									<td>:</td>
									<td><?php echo $result['address']; ?></td>
								</tr>
								<tr>
									<td>City</td>
									<td>:</td>
									<td><?php echo $result['city']; ?></td>
								</tr>
								<tr>
									<td>Zip Code</td>
									<td>:</td>
									<td><?php echo $result['zip']; ?></td>
								</tr>
								<tr>
									<td>Country</td>
									<td>:</td>
									<td><?php echo $result['country']; ?></td>
								</tr>
								<tr>
									<td></td>
									<td></td>
									<td><a href="editprofile.php" class="btn btn-primary checkout-btn pull-right outer-right-xs">Update Profile</a></td>
								</tr>
								<tr><td height="15px"></td></tr>
							</table>
									</td>
								</tr>
							</table>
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
		    	<h4 class="unicase-checkout-title">River Delta Bd</h4>
		    </div>
		    <div class="">
				<p align="justify">
				    Hello <?php echo $name; ?>, We are very much happy to see with us, 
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