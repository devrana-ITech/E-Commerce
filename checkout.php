<?php include('inc/header.php'); ?>
<?php include('config/db.php'); ?>
<?php
$login = Session::get("cuslogin");
if($login){
	//header("location:order.php");
	echo " <script> window.location='order.php' </script> ";
}
?>
<?php     		
    if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['login']))
    	{
        	$custLogin=$cmr->customerLogin($_POST);
    	}
?>
<?php include ('nav/nav_top.php'); ?>
<?php
if(isset($_REQUEST['f_action'])){
		$f_action=$_REQUEST['f_action'];
	}
	if(isset($_REQUEST['name'])){
		$name=$_REQUEST['name'];
	}
	if(isset($_REQUEST['action'])){
		$action=$_REQUEST['action'];
	}
	if(isset($_REQUEST['phone'])){
		$phone=$_REQUEST['phone'];
	}
	if(isset($_REQUEST['MasterKey'])){
		$MasterKey=$_REQUEST['MasterKey'];
	}
	if(isset($_REQUEST['address'])){
		$address=$_REQUEST['address'];
	}
	if(isset($_REQUEST['city'])){
		$city=$_REQUEST['city'];
	}
	if(isset($_REQUEST['zip'])){
		$zip=$_REQUEST['zip'];
	}
	if(isset($_REQUEST['country'])){
		$country=$_REQUEST['country'];
	}
	if(isset($_REQUEST['email'])){
		$email=$_REQUEST['email'];
		
	}if(isset($_REQUEST['pass'])){
		$pass=$_REQUEST['pass'];
	}
if($f_action=='save'){
    //$mailquery  = "SELECT * FROM tbl_customer WHERE email='$email'";
    	//var_dump($mailquery);
    	//$mailchk    = mysqli_query($conn,$mailquery);
    	//if(mysqli_num_rows($mailquery) > 0){
            //echo 'The email already exists';
    $sql = "SELECT * FROM tbl_customer WHERE email='$email'" ;
    //$sql = "SELECT count(email) FROM tbl_customer WHERE email='$email'" ;
    $res_1=mysqli_query($conn,$sql);
    $checkrows=mysqli_num_rows($res_1);
//var_dump($sql);
//var_dump($checkrows);
    if( $checkrows > 0 ){
    //die( "There is already a user with that email!" ) ;
    $msg='There is already a user with that email!';
   
        }else{
            $sql="insert into tbl_customer (name, address, city, country, zip, phone, email, pass,mk)
            values('$name','$address','$city', '$country', '$zip', '$phone', '$email', password('$pass'), '$pass')";
            $res=mysqli_query($conn,$sql);
       // var_dump($sql);
        }
if($res){
        $customerReg='Your Registration is Successful!!!';
        
        //mail sending
        $to      = $email;
        $subject = 'Registration Confirm with River Delta Bd';
        $message = '<p align="center"><b>Registration Confirm with Style Bangla</b></p>One small step for you, but one giant leap ahead for your shoppping experience.';
        $headers = 'From: info@stylebngla.com' . "\r\n" .
            'Reply-To: info@stylebangla.com' . "\r\n" .
            'X-Mailer: PHP/' . phpversion();

        //mail($to, $subject, $message, $headers);
        if(mail($to, $subject, $message, $headers)){
            //echo 'Your mail has been sent successfully.';
            $msg='There is already a user with that email!';
        } else{
            echo 'Unable to send email. Please try again.';
        }
        //end of mail sending        
        
    }else{
        $customerReg_1='Your Registration is Failed!!!';
    }
}
?>
<!-- for login as facebook -->
<script>
  window.fbAsyncInit = function() {
    FB.init({
      appId      : '{your-app-id}',
      cookie     : true,
      xfbml      : true,
      version    : '{api-version}'
    });
      
    FB.AppEvents.logPageView();   
      
  };

  (function(d, s, id){
     var js, fjs = d.getElementsByTagName(s)[0];
     if (d.getElementById(id)) {return;}
     js = d.createElement(s); js.id = id;
     js.src = "https://connect.facebook.net/en_US/sdk.js";
     fjs.parentNode.insertBefore(js, fjs);
   }(document, 'script', 'facebook-jssdk'));


FB.getLoginStatus(function(response) {
    statusChangeCallback(response);
});


{
    status: 'connected',
    authResponse: {
        accessToken: '...',
        expiresIn:'...',
        signedRequest:'...',
        userID:'...'
    }
}
</script>
<!-- end of Facebook login script -->
</header>

<!-- ============================================== HEADER : END ============================================== -->




<div class="breadcrumb">
	<div class="container">
		<div class="breadcrumb-inner">
		    	<i><a href="<php echo $baseref; ?>">Home</a> / Checkout</i>
		<!--	<ul class="list-inline list-unstyled">
				<li><a href="#">Home</a></li>
				<li class='active'>Checkout</li> -->
			</ul>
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

	<!-- panel-heading -->
		<div class="panel-heading">
    	<h4 class="unicase-checkout-title">
	        <a data-toggle="collapse" class="" data-parent="#accordion" href="#collapseOne">
	          <span>1</span>Guest Register Form:
	        </a>
	     </h4>
    </div>
    <!-- facebook login continue -->
    <!--
    <script async defer crossorigin="anonymous" src="https://connect.facebook.net/en_US/sdk.js#xfbml=1&version=v5.0&appId=741510996326961&autoLogAppEvents=1"></script>
    <div class="fb-login-button" data-width="" data-size="large" data-button-type="continue_with" data-auto-logout-link="false" data-use-continue-as="true"></div>
    -->
    <!-- end facebook login -->
    <!-- panel-heading -->

	<div id="collapseOne" class="panel-collapse collapse in">

		<!-- panel-body  -->
		<?php     		
            //if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['login']))
    	//{
        //	$custLogin=$cmr->customerLogin($_POST);
    	//}
        ?>
	    <div class="panel-body">
			<div class="row">		
            <?php
    	        if(isset($customerReg)){
    	            echo'<font color="green"><b>';
    		        echo $customerReg;
    		        echo'</b></font>';
    	        }
    	        if(isset($customerReg_1)){
    	            echo'<font color="redn"><b>';
    		        echo $customerReg_1;
    		        echo'</b></font>';
    	        }
    	        if(isset($msg)){
    	            echo'<font color="red"><b>';
    		        echo $msg;
    		        echo'</b></font>';
    	        }
    	       
    	        
    	    ?>
				<!-- guest-login -->			
				<div class="col-md-6 col-sm-6 guest-login">
				    
<fb:login-button 
  scope="public_profile,email"
  onlogin="checkLoginState();">
</fb:login-button>
<script>
function checkLoginState() {
  FB.getLoginStatus(function(response) {
    statusChangeCallback(response);
  });
}
</script>
                
					<h4 class="checkout-subtitle outer-top-vs"></h4>
					<form class="register-form" role="form" action="" method="post">
					<input type="hidden" name="f_action" value="save">
					<input type="text" name="name" class="form-control unicase-form-control text-input" placeholder="Name please" required style="background-color:#ddd;"/>
					<p></p>	
					<input type="text" name="phone" class="form-control unicase-form-control text-input" placeholder="Phone number please" required style="background-color:#ddd;"/>
					<p></p>				
					<input type="text" name="address" class="form-control unicase-form-control text-input" placeholder="Address please" required style="background-color:#ddd;"/>
					<p></p>
					<input type="text" name="city" class="form-control unicase-form-control text-input" placeholder="City name please" required style="background-color:#ddd;"/>
					<p></p>
					<input type="text" name="zip" class="form-control unicase-form-control text-input" placeholder="Zip-Code please" required style="background-color:#ddd;"/>
					<p></p>
					<select id="country" name="country" class="form-control unicase-form-control text-input" style="background-color:#ddd;">
							<option value="null">Select a Country</option>         
							<option value="Afghanistan">Afghanistan</option>
							<option value="Albania">Albania</option>
							<option value="Algeria">Algeria</option>
							<option value="Argentina">Argentina</option>
							<option value="Armenia">Armenia</option>
							<option value="Aruba">Aruba</option>
							<option value="Australia">Australia</option>
							<option value="Austria">Austria</option>
							<option value="Azerbaijan">Azerbaijan</option>
							<option value="Bahamas">Bahamas</option>
							<option value="Bahrain">Bahrain</option>
							<option selected value="Bangladesh">Bangladesh</option>

		         	</select>
		         	<p></p>
		         	<input type="text" name="email" class="form-control unicase-form-control text-input" id="exampleInputEmail1" placeholder="Email please" required style="background-color:#ddd;"/>
		         	<p></p>
		         	<input type="password" name="pass" class="form-control unicase-form-control text-input" placeholder="Create Password" required style="background-color:#ddd;"/>
		         	<p></p>
					<button type="submit" class="btn-upper btn btn-primary checkout-page-button checkout-continue ">Continue</button>
				</form>
				</div>
				<!-- guest-login -->

				<!-- already-registered-login -->
				<div class="col-md-6 col-sm-6 already-registered-login">
					<!--<h4 class="checkout-subtitle">Welcome to River Delta Bd </h4>
					<p align="justify">
						We are an online marketplace and these are the terms and conditions governing your access and use of River Delta Bd along with its related sub-domains, sites, mobile app, services and tools (the "Site"). By using the Site, you hereby accept these terms and conditions (including the linked information herein) and represent that you agree to comply with these terms and conditions (the "User Agreement").
					</p>-->
				</div>	
				<!-- already-registered-login -->		

			</div>			
		</div>
		<!-- panel-body  -->

	</div><!-- row -->

</div>
<!-- checkout-step-01  -->
					    <!-- checkout-step-02  -->
					  	<div class="panel panel-default checkout-step-02">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseTwo">
						          <span>2</span>Billing Information
						        </a>
						      </h4>
						    </div>
						    <div id="collapseTwo" class="panel-collapse collapse">
						      <div class="panel-body">
						      
						      </div>
						    </div>
					  	</div>
					  	<!-- checkout-step-02  -->

						<!-- checkout-step-03  -->
					  	<div class="panel panel-default checkout-step-03">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseThree">
						       		<span>3</span>Shipping Information
						        </a>
						      </h4>
						    </div>
						    <div id="collapseThree" class="panel-collapse collapse">
						      <div class="panel-body">
						      Azimpur, Dhaka
						      </div>
						    </div>
					  	</div>
					  	<!-- checkout-step-03  -->

						<!-- checkout-step-04  -->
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
							    You can pay directly online <a href=""></a> or can pay after receive your order.
							    </div>
					    	</div>
						</div>
						<!-- checkout-step-04  -->

						<!-- checkout-step-05  -->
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
						       
						      </div>
						    </div>
					    </div>
					    <!-- checkout-step-05  -->

						<!-- checkout-step-06  -->
					  	<div class="panel panel-default checkout-step-06">
						    <div class="panel-heading">
						      <h4 class="unicase-checkout-title">
						        <a data-toggle="collapse" class="collapsed" data-parent="#accordion" href="#collapseSix">
						        	<span>6</span>Order Review
						        </a>
						      </h4>
						    </div>
					    	<div id="collapseSix" class="panel-collapse collapse">
					      		<div class="panel-body">
					        		Please click here <a href="cart.php">your cart</a>
					      		</div>
					    	</div>
					  	</div>
					  	<!-- checkout-step-06  -->
					  	
					</div><!-- /.checkout-steps -->
				</div>
				<div class="col-md-4">
					<!-- checkout-progress-sidebar -->
<div class="checkout-progress-sidebar ">
	<div class="panel-group">
		<div class="panel panel-default">
			<div class="panel-heading">
		    	<h4 class="unicase-checkout-title">Please log in below</h4>
		    </div>
		    <div class="">
				<h4 class="checkout-subtitle"></h4>
					<p class="text title-tag-line"></p>
					<?php     		
					    if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['login']))
					    	{
					        	$custLogin=$cmr->customerLogin($_POST);
					    	}
					?>
					<?php
		    			if(isset($custLogin)){
		    				echo $custLogin;
		    			}
		    		?>
					<form action="" method="post">
						<div class="form-group">
					    <label class="info-title" for="exampleInputEmail1">Email Address <span>*</span></label>
					    <input type="email" name="email" class="form-control unicase-form-control text-input" id="exampleInputEmail1" placeholder="Email" style="background-color:#ddd;>
					  </div>
					  <div class="form-group">
					    <label class="info-title" for="exampleInputPassword1">Password <span>*</span></label>
					    <input type="password" name="pass" class="form-control unicase-form-control text-input" id="exampleInputPassword1" placeholder="Password" style="background-color:#ddd;>
					    <a href="mailto:masud_al@yahoo.com" class="forgot-password">Forgot your Password?</a>
					  </div>
					  <button type="submit" name="login" class="btn-upper btn btn-primary checkout-page-button">Login</button>
					</form>		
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