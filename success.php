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
		<div class="breadcrumb-inner"><p></p>
			<i><a href="<php echo $baseref; ?>">Home</a> / Order Complete</i>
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
						      <h4 class="unicase-checkout-title" style="color:#004c51">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseTwo">
						        <?php     
                                    $to_email = 'masud_al@yahoo.com';
                                    $subject = 'Testing PHP Mail';
                                    $message = 'This mail is sent using the PHP mail function';
                                    $headers = 'From: noreply @ company . com';
                                    mail($to_email,$subject,$message,$headers);
                                ?>
						        <?php
            						$id      = Session::get("cmrId");
            						$getData = $cmr->getCustomerData($id);
            						$result = $getData->fetch_assoc();
            						$name= $result['name'];
            						$email=$result['email'];
            						 
            						$from= 'Crystal Electronics & Power';
            						$subject= 'You have successfully post your order';
                                    $body= 'Thank you very much for giving us the oportunity top serve you, we have received your order, wish in very short time you will be able
                                     to get your product(s), for tracking your order please login <a href="http://www.stylebangla.com/order-tracking/login.php"> Order Tracking Here</a> ';
            						$msg= "Dear $name ,\n$body";
                                    mail($email, $subject, $msg, 'From:' . $from);
                                    echo 'Email sent to: ' . $email. '<br>';
                                    $headers = "MIME-Version: 1.0" . "\r\n";
                                    $headers .= "Content-type:text/html;charset=UTF-8" . "\r\n";
                                    if (mail($email, $subject, $msg, $headers)) {
                                       //echo "Email sent";
                                      }else{
                                       echo "Failed to send email. Please try again later";
                                    }
            					 ?>   
						         <!--Your order succesfully saved!!!-->
						        </a>
						      </h4>
						    </div>
					  	</div>
					  	<!-- checkout-step-01  -->

						<!-- checkout-step-02  -->
					  	<div class="panel panel-default checkout-step-03">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseThree">
						       		<span style="font-family:Kreon;color:green"><font color="green">Received you order</font></span>
						       		<h5><fon color="green">Thank you for your shopping here,</h5>
						       		<h6> Style Bangla Team will reach you with your product(s) to your door in very short time
						       		<!--, please pay(if you did not complete paying) the amount with our following--> 
						       		</h6><h4><font color="red">bKASH</font> Number:<font color="green">01734469060</font></h4>
						        </a>
						      </h4>
						    </div>
						    <!--<div id="collapseThree" class="panel-collapse collapse">
						      <div class="panel-body">
						      Please click <a href="paymentoffline.php">Payment Online</a>
						      </div>-->
						    </div>
					  	</div>
					  	<!-- checkout-step-02  -->

						
						
					  </div>
					</div>
				</div>
<!-- checkout-step-05  -->
					  	
					
				
<div class="col-md-4">
<!-- checkout-progress-sidebar -->
<!--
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
-->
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