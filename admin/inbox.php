<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>
<?php include '../config/db.php';?>
<?php
$filepath = realpath(dirname(__FILE__));
include_once ($filepath.'/../classes/Cart.php');
$ct = new Cart();
$fm = new Format();
?>
<?php
	if(isset($_GET['shiftid'])){
		$id= $_GET['shiftid'];
		$time   = $_GET['time'];
		$price  = $_GET['price'];
		$shift  = $ct->productShift($id,$time,$price);
	}
?>

<?php
	if(isset($_GET['delproid'])){
		$id= $_GET['delproid'];
		$time   = $_GET['time'];
		$price  = $_GET['price'];
		$delOrder  = $ct->delProductShift($id,$time,$price);
	}
?>
<?php
if(isset($_REQUEST['f_action'])){
   $f_action=$_REQUEST['f_action'];
}
if(isset($_REQUEST['proid'])){
   $proid=$_REQUEST['proid'];
}
if($f_action=='received'){
    $sql_order_update="UPDATE tbl_order set status='2' where id='$proid'";
    $res_order_update=mysqli_query($conn,$sql_order_update);
        if($res_order_update){
            echo'UPDATED';
        }else{
            echo'error';
        }
    }
?>
        <div class="grid_10">
            <div class="box round first grid">
                <h2>Order Details</h2>
                <?php
                	if(isset($shift)){
                		echo $shift;
                	}

                	if(isset($delOrder)){
                		echo $delOrder;
                	}
                ?>
                <div class="block">        
                    <table class="data display datatable" id="example">
					<thead>
						<tr>
							<th>ID</th>
							<th>Order Time</th>
							<th>Product</th>
							<th>Qnt</th>
							<th>Price</th>
							<th>Cust Id</th>
							<th>Name</th>
							<th>Address</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody>
					<?php						
						$getOrder = $ct->getAllOrderProduct();
						if($getOrder){
							while($result = $getOrder->fetch_assoc()){
							    $cid=$result['cmrId'];
                        $cusname="select name from tbl_customer where id= '$cid'";
                        //var_dump($cusname);
                        $cusres=mysqli_query($conn, $cusname);
                        $cusrow=mysqli_fetch_array($cusres);
                        $mkey=$cusrow['0'];
                        $cname=$cusrow['0'];
                        
                        
                        
                       
					?>
						<tr class="odd gradeX">
							<td><?php echo $result['id']; ?></td>
							<td><?php echo $fm->formatDate($result['dt']); ?></td>
							<td><?php echo $fm->textShorten($result['productName'], 25); ?></td>
							<td><?php echo $result['quantity']; ?></td>
							<td>Tk. <?php echo $result['price']; ?></td>
							<td align="center" style="background-color:#ddd"><?php echo $result['cmrId']; ?></td>
							<td><?php echo $cname; ?></td>
							<td><a href="customer.php?custId=<?php echo $result['cmrId']; ?>">View Details</a></td>

							<?php
								if($result['status']=='0') {
							?>
							<td><a href="?shiftid=<?php echo $result['cmrId']; ?>&price=<?php echo $result['price']; ?>&time=<?php echo $result['dt']; ?>">Shifted</a></td>
							<?php
								}elseif ($result['status'] =='1') {
							?>
							<td><a href="?f_action=received&shiftid=<?php echo $result['cmrId']; ?>&proid=<?php echo $result['id']; ?>">Pending</td>
							<?php }else{	?>
							<td><a href="?delproid=<?php echo $result['cmrId']; ?>&price=<?php echo $result['price']; ?>&time=<?php echo $result['dt']; ?>">Removed</a></td>
							<?php }	?>
						</tr>
					<?php } } ?>						
					</tbody>
				</table>
               </div>
            </div>
        </div>
<script type="text/javascript">
    $(document).ready(function () {
        setupLeftMenu();

        $('.datatable').dataTable();
        setSidebarHeight();
    });
</script>
<?php include 'inc/footer.php';?>
