<div class="cnt-account">
          <ul class="list-unstyled">
            <?php 
			$id=$_SESSION['SESS_USERID'];			
			$name=$_SESSION['SESS_USERNAME'] ;			
			?>
            <?php
              //$cmrId = Session::get("cmrId");
              //$chkOrder = $ct->checkOrder($cmrId);
			  $sql_order="select * tbl_order where cmrId='$id'";
			  $chkOrder=mysqli_query($conn,$sql_order);
              if($chkOrder){ ?>
                <li><a href="orderdetails.php"><i class="icon fa fa-shopping-cart"></i><i>Order</i></a></li>
            <?php } ?>
			<li><a href="https://riverdeltabd.com/"><i class="icon fa fa-home"></i><i>Home</i></a> </li>
            <?php
                $login = $_SESSION['SESS_LOGGEDIN'];
                  if ($login){
            ?>
             <li><i class="icon fa fa-user"></i><i><?php echo $name; ?></i></a> </li>
            <?php } ?>
            <!--
            <li><a href="#"><i class="icon fa fa-user"></i>My Account</a></li>
            -->
            
            <!--
            <li><a href="#"><i class="icon fa fa-shopping-cart"></i>My Cart</a></li>
            <li><a href="#"><i class="icon fa fa-check"></i>Checkout</a></li>
            -->
            <?php
            $login = $_SESSION['SESS_LOGGEDIN'];
			
            if($login==false){
			?>
            <li><a href="login.php"><i class="icon fa fa-lock"></i><i>Login</i></a></li>&nbsp;
			<?php
            }else{ ?>
               <li><i class="fa fa-sign-out"></i><a href="logout.php"><i>Logout</i></a>&nbsp;</i>
            <?php
            }
            ?>            
          </ul>
        </div>