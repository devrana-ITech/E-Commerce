<script>window.location = 'paymentonline.php';</script>
<?php include('inc/header.php'); ?>
<?php
$login = Session::get("cuslogin");
if($login==false){
    //header("location:login.php");
    echo "<script>window.location = 'checkout.php';</script>";
}
?>

<?php include ('nav/nav_top.php'); ?>
</header>

<!-- ============================================== HEADER : END ============================================== -->
<div class="breadcrumb">
	<div class="container">
		<div class="breadcrumb-inner">
			<i><a href="<php echo $baseref; ?>">Home</a> / Order</i>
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
						          <span>1</span>Billing Information
						        </a>
						      </h4>
						    </div>
						    <div id="collapseTwo" class="panel-collapse collapse">
						      <div class="panel-body">
						      Address: 114/116 Mazar Road, Mirpur-1, Dhaka<br>
						      Mobile:01717-XXXXXX<br>
						      Email: info@silkenterprisebd.com
						      </div>
						    </div>
					  	</div>
					  	<!-- checkout-step-01  -->

						<!-- checkout-step-02  -->
					  	<div class="panel panel-default checkout-step-03">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseThree">
						       		<span>2</span>Shipping Information
						        </a>
						      </h4>
						    </div>
						    <div id="collapseThree" class="panel-collapse collapse">
						      <div class="panel-body">
						      <?php
						    		$id      = Session::get("cmrId");
						    		$getData = $cmr->getCustomerData($id);
						    			if($getData){
						    				while($result = $getData->fetch_assoc()){
						    	?> 
						      	Name: <?php echo $result['name']; ?><br>
						      	Shipping Address: <?php echo $result['address']; ?><br>
						      	Zip Code: <?php echo $result['zip']; ?><br>
						      	Email: <?php echo $result['email']; ?><br>
						      	Mobile: <?php echo $result['phone']; ?><br>
						  		<?php } } ?>
						      </div>
						    </div>
					  	</div>
					  	<!-- checkout-step-02  -->

						<!-- checkout-step-03  -->
					    <div class="panel panel-default checkout-step-04">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseFour">
						        	<span>4</span>Shipping Method
						        </a>
						      </h4>
						    </div>
						    <div id="collapseFour" class="panel-collapse collapse">
							    <div class="panel-body">
							     <h2>Pay online <br> Payment after receiving the order</h2>
							    </div>
					    	</div>
						</div>
						<!-- checkout-step-03  -->

						<!-- checkout-step-04  -->
					  	<div class="panel panel-default checkout-step-05">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseFive">
						        	<span>5</span>Payment Information
						        </a>
						      </h4>
						    </div>
						    <div id="collapseFive" class="panel-collapse collapse">
						      <div class="panel-body">
						      	<?php
						    		$getData = $cmr->getCustomerData($id);
						    		$result = $getData->fetch_assoc()
						      	?>
						      	<form name="pay-online" action="" method="post">
						       <input type="text" name="name" class="form-control unicase-form-control text-input" placeholder="<?php echo $result['name']; ?>">
						       <input type="text" name="bank_ac" class="form-control unicase-form-control text-input" id="exampleInputPassword1" placeholder="Your Account Number">
						       <input type="text" name="pass" class="form-control unicase-form-control text-input" id="exampleInputPassword1" placeholder="CVV">
						       <input type="text" name="pass" class="form-control unicase-form-control text-input" id="exampleInputPassword1" placeholder="Expiration Date like MM/YY">
						        <button type="submit" name="login" class="btn-upper btn btn-primary checkout-page-button">Submit your order</button>
						   		</form>
						      </div>
						    </div>
					    </div>
					    <!-- checkout-step-04  -->

						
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