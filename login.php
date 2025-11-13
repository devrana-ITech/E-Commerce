
<script> window.location='checkout.php' </script>
<?php include('inc/header.php'); ?>
<?php
$login = Session::get("cuslogin");
if($login==true){
	//header("location:order.php");
	//echo " <script> window.location='order.php' </script> ";
	echo " <script> window.location='cart.php' </script> ";
}
?>
<?php     		
    if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['login']))
    	{
        	$custLogin=$cmr->customerLogin($_POST);
    	}
?>
<div class="main">
    <div class="content">
    	 <div class="login_panel">
        	<h3>Existing Customers</h3>
        	<?php
    			if(isset($custLogin)){
    				echo $custLogin;
    			}
    		?>
        	<p>Sign in with the form below.</p>
        	<form action="" method="post">
                <input name="email" type="text" placeholder="Your email please !"/>
                <input name="pass" type="password" placeholder="Your password please !"/>
                <div class="buttons"><div><button class="grey" name="login">Sign In</button></div></div>
            </form>
        </div>
        <?php     		
    		if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['register']))
    			{
        			$customerReg=$cmr->customerRegistration($_POST);
    			}
		?>
    	<div class="register_account">
    	<?php
    	if(isset($customerReg)){
    		echo $customerReg;
    	}
    	?>	
    		<h3>Register New Account</h3>
    		<form action="" method="post">
		   			 <table>
		   				<tbody>
						<tr>
						<td>
							<div>
							<input type="text" name="name" placeholder="Name please"/>
							</div>
							
							<div>
							   <input type="text" name="city" placeholder="City name please"/>
							</div>
							
							<div>
								<input type="text" name="zip" placeholder="Zip-Code please"/>
							</div>
							<div>
								<input type="text" name="email" placeholder="Email please"/>
							</div>
		    			 </td>
		    			<td>
						<div>
							<input type="text" name="address" placeholder="Address please"/>
						</div>
		    		<div>
						<select id="country" name="country" class="frm-field required">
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
				 </div>		        
	
		           <div>
		          <input type="text" name="phone" placeholder="Phone number please"/>
		          </div>
				  
				  <div>
					<input type="text" name="pass" placeholder="Password here please"/>
				</div>
		    	</td>
		    </tr> 
		    </tbody></table> 
		   <div class="search"><div>
		   	<!--
		   	<input type="submit" name="register" value="Create Account" />
		   	-->
		   	<button class="grey" name="register">Create Account</button>
		   
		   </div></div>		   
		    <div class="clear"></div>
		    </form>
    	</div>  	
       <div class="clear"></div>
    </div>
 </div>
</div>
<?php //include('inc/footer.php'); ?>