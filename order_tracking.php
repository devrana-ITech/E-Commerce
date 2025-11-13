<?php include('inc/header.php'); ?>
<?php 
include'config/db.php'; 
//include'../helpers/Format.php';
?>

<?php
session_start(); 
	if(!isset($_GET['id'])){
		echo "<meta http-equiv='refresh' content='0;URL=?id=live'>";
	}
?>
<?php include ('nav/nav_top.php'); ?>
<?php //include ('top.php'); ?>
</header>
<div class="main">
    <div class="content">
    	<div class="cartoption">		
			<div class="cartpage">
			    			    	
			    	<table width="100%">
			    		<tr><td height="15px"></td></tr>
			    		<tr><td align="center">
						<table class="tblone" style="border:1px solid #ddd; border-radius:4px">
							<tr><td colspan="12" align="left"><h3>Your Order Details</h3></td></tr>
							<tr style="border-bottom:1px solid #ddd;border-top:1px solid #ddd">
								<th>&nbsp;</th>
								<th>No</th>
								<th>&nbsp;</th>
								<th>Product Name</th>
								<th>&nbsp;</th>
								<th style="text-align:center">Image</th>
								<th>Quantity</th>
								<th>&nbsp;</th>
								<th>Price</th>
								<th>Date</th>
								<th>Status</th>
								<th>Action</th>
							</tr>
							<tr><td colspan="12" height="10px" style="border-bottom:1px solid #ddd"></td></tr>
							<?php
							    $cmrId  = Session::get("cmrId");
								$getPro="select * from tbl_order where cmrId='$cmrId'";
								//echo $getPro;
								$getOrder=mysqli_query($conn, $getPro);
								//$getOrder = $ct -> getOrderedProduct($cmrId); 
								if($getOrder){
									$i = 0;									
									//while($result=$getOrder->fetch_assoc()){
									while($result=mysqli_fetch_array($getOrder)){
									$i++;								
							?>
							<tr style="border-bottom:1px solid #ddd">
								<th>&nbsp;</th>
								<td style="border-right:1px solid #ddd"><?php echo $i ; ?></td>
								<th>&nbsp;</th>
								<td style="border-right:1px solid #ddd"><?php echo $result['productName']; ?></td>
								<th>&nbsp;</th>
								<td style="border-right:1px solid #ddd"><img src="../admin/<?php echo $result['image']; ?>" height="100px"></td>
								
								<td style="text-align:center; border-right:1px solid #ddd"><?php echo $result['quantity']; ?></td>
								<td>&nbsp;</td>
								<td style="border-right:1px solid #ddd">Tk. 
									<?php 
										$total = $result['price'] * $result['quantity'];
										//echo $total; 
										echo $result['price'];
									?>									
								</td>
								<td style="border-right:1px solid #ddd"><?php echo $result['dt']; ?></td>
								<td style="border-right:1px solid #ddd">
									<?php 
										if($result['status']=='0'){
											echo'&nbsp;Pendind&nbsp;';
										} elseif($result['status']=='1'){ 
											echo'&nbsp;Shifted&nbsp;';
										
										}else{
											echo'OK';
										}
									?>
									
								</td>
								
								
								<?php
									if($result['status']=='1'){
								?>
								<td style="border-right:1px solid #ddd"><a href="?customerId=<?php echo $cmrId ; ?>&price=<?php echo $result['price']; ?>&time=<?php echo $result['dt']; ?>">Confirm</a></td>
								<?php
									}elseif($result['status']=='2'){
								?>
								<td style="border-right:1px solid #ddd">OK</td>
								<?php
									}elseif($result['status']=='0'){
								?>
								<td>&nbsp;N/A&nbsp;</td>
								<?php } ?>								
							</tr>						
						<?php } } ?>
						</table>
					</td>
					</tr>
					<tr><td height="15px"></td></tr>
					</table>			     
					   
					</div>
					
    	</div>  	
       <div class="clear"></div>
    </div>
 </div>
</div>
<?php
    include('inc/footer.php');
?>