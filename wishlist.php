<?php include('inc/header.php'); ?>
<?php include ('nav/nav_top.php'); ?>
<?php
	if(isset($_GET['delwlistid'])){
		$productId = $_GET['delwlistid'];
		$delWlist  = $pd->delWlistData($cmrId, $productId);
	}
?>
<style>
table.tblone img {height:60px;width:70px;border:0px solid #ddd;}
</style>

 <div class="main" style="background-color:#fff">
    <div class="content" style="text-align:center">
    	<div class="cartoption">		
			<div class="cartpage" style="text-align:center">
			    	
			    	<table width="100%">
			    	    <tr><td align="center" height="15px"></td></tr>
			    	    <tr><td align="center">
			    		<table class="tblone" style="width:70%; background-color:#ddd; border-radius:4px;font-family:Kreon">
			    		    <tr><td colspan="5" style="text-align:left; background-color:#fff"><h2 >Wish List</h2></td></tr>
							<tr style="background-color:#5AA3CE; height:22px">
								<th>&nbsp;&nbsp;Sl</th>
								<th>Product Name</th>
								<th>Price</th>								
								<th>Image</th>
								<th>Action</th>
							</tr>
							<?php
								//echo $cmrId;
								$checkwlist = $pd -> checkWlistData($cmrId); 
								if($checkwlist){
									$i = 0;
									while($result=$checkwlist->fetch_assoc()){
									$i++;								
							?>
							<tr>
								<td>&nbsp;&nbsp;<?php echo $i ; ?></td>
								<td><?php echo $result['productName']; ?></td>
								<td>Tk. <?php echo $result['price']; ?></td>	
								<td><img src="admin/<?php echo $result['image']; ?>"></td>
								<td>
									<a href="details.php?proid=<?php echo $result['productId']; ?>">Buy Now</a> ||
									<a href="?delwlistid=<?php echo $result['productId']; ?>">Remove</a>
								</td>
							</tr>
						     <tr><td colspan="5" style="text-align:left; background-color:#fff;height:1px"></td></tr>
						<?php } } ?>
						</table> 
						</td></tr></table>
					</div>
					<div class="shopping">
						<div class="shopleft" style="width:100%; text-align:center">
							<a href="index.php"> <img src="images/shop.png" alt="" /></a>
						</div>						
					</div>
    	</div>  	
       <div class="clear"></div>
    </div>
 </div>
</div>
<?php
include('inc/footer.php');
?>