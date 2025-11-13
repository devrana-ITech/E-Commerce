<?php include('inc/header.php'); ?>
<?php
$login = Session::get("cuslogin");
if($login==false){
    header("location:login.php");
}
?>
<style>
table.tblone img {height:60px;width:70px;}
</style>
<?php include ('nav/nav_top.php'); ?>
 <div class="main" style="background-color:#fff">
    <div class="content">
    	<div class="cartoption">		
			<div class="cartpage">
			    	
			    		<table width="100%">
			    	    <tr><td align="center" height="15px"></td></tr>
			    	    <tr><td align="center">
			    		<table class="tblone" style="width:70%; background-color:#ddd; border-radius:4px;font-family:Kreon">
			    		    <tr><td colspan="5" style="text-align:left; background-color:#fff"><h2>Compare</h2></td></tr>
							<tr style="background-color:#5AA3CE; height:22px">
								<th>&nbsp;&nbsp;Sl</th>
								<th>Product Name</th>
								<th>Price</th>								
								<th>Image</th>
								<th>Action</th>
							</tr>
							<?php
								$cmrId = Session::get("cmrId");
								$getPd = $pd -> getCompareData($cmrId); 
								if($getPd){
									$i = 0;
									while($result=$getPd->fetch_assoc()){
									$i++;								
							?>
							<tr>
								<td>&nbsp;&nbsp;<?php echo $i ; ?></td>
								<td><?php echo $result['productName']; ?></td>
								<td>Tk. <?php echo $result['price']; ?></td>	
								<td><img src="admin/<?php echo $result['image']; ?>"></td>
								<td><a href="details.php?proid=<?php echo $result['productId']; ?>">View</a></td>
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