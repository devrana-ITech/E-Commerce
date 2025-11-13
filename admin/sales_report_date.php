<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>

<?php
if(isset($_REQUEST['udate'])){
	$udate=$_REQUEST['udate'];
}
if(isset($_REQUEST['udate_1'])){
	$udate_1=$_REQUEST['udate_1'];
}
$conn = mysqli_connect("localhost","riverdeltabd_rdb","#%2isMill@h*","riverdeltabd_rdb");
// Check connection
if (mysqli_connect_errno())
  {
  echo "Failed to connect to MySQL: " . mysqli_connect_error();
  }
define('id', 0);
define('cmrId', 1);
define('productId', 2);
define('productName', 3);
define('quantity', 4);
define('price', 5);
define('dt', 7);
define('status', 8);
define('udate', 9);

	$sql="select * from tbl_sales where udate between '$udate' and '$udate_1'";
	$result = mysqli_query($conn, $sql);
	//var_dump($sql);
?>

<?php
	if(isset($_GET['delproid'])){
		$id= $_GET['delproid'];
		$time   = $_GET['time'];
		$price  = $_GET['price'];
		$delOrder  = $ct->delProductShift($id,$time,$price);
	}
?>
        <div class="grid_10">
            <div class="box round first grid">
                <h2>Sales Report Date Wise</h2>
                
                <div class="block">  
                <fom name="sales" action="sales_report_date.php" method="post">
                <b><font color="#204562">Date Wise search:</font></b> From 
                <select name="udate">
                	<?php
                		$date_sql="select distinct udate from tbl_sales";
                		$date_result=mysqli_query($conn, $date_sql);
                		while ($date_row = mysqli_fetch_array($date_result)) {
                			$udate=trim($date_row[0]);
                	?>
                	<option value="<?php echo $udate; ?>"><?php echo $udate; ?>
                	<?php }?>
                </select>
                to
                <select name="udate_1">
                	<?php
                		$date_sql="select distinct udate from tbl_sales";
                		$date_result=mysqli_query($conn, $date_sql);
                		while ($date_row = mysqli_fetch_array($date_result)) {
                			$udate=trim($date_row[0]);
                	?>
                	<option value="<?php echo $udate; ?>"><?php echo $udate; ?></option>
                	<?php }?>
                </select>                
                <input type="submit" name="submit" value="Submit">
            </form>
            <hr>
<!-- for print -->
<link rel="stylesheet" type="text/css" href="print.css" />
<link rel="stylesheet" type="text/css" href="Style.css" />
<script type="text/javascript">
/*--This JavaScript method for Print command--*/
    function PrintDoc() {
        var toPrint = document.getElementById('printarea');
        var popupWin = window.open('', '_blank', 'width=350,height=150,location=no,left=200px');
        popupWin.document.open();
        popupWin.document.write('<html><title>::Preview::</title><link rel="stylesheet" type="text/css" href="print.css" /></head><body onload="window.print()">')

        popupWin.document.write(toPrint.innerHTML);
        popupWin.document.write('</html>');
        popupWin.document.close();
    }

/*--This JavaScript method for Print Preview command--*/

    function PrintPreview() {
        var toPrint = document.getElementById('printarea');
        var popupWin = window.open('', '_blank', 'width=350,height=150,location=no,left=200px');
        popupWin.document.open();
        popupWin.document.write('<html><title>::Print Preview::</title><link rel="stylesheet" type="text/css" href="print.css" media="screen"/></head><body>')
        popupWin.document.write(toPrint.innerHTML);
        popupWin.document.write('</html>');
        popupWin.document.close();
    }
</script>
<div id="printarea">
                    <table class="data display datatable" id="example">
					<thead>
						<tr>
							<th>ID</th>
							<th>Order Time</th>
							<th>Product</th>
							<th>Quantity</th>
							<th>Price</th>
							<th>Cust Id</th>							
							<th>Address</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody>
					<?php						
						while ($row = mysqli_fetch_array($result)) {	
							$id=trim($row[0]);
							$cmrId=trim($row[1]);	
							$productName=trim($row[3]);
							$quantity=trim($row[4]);
							$price=trim($row[5]);
							$dt=trim($row[7]);	
							$status=trim($row[8]);	

					?>
						<tr class="odd gradeX">
							<td><?php echo $id; ?></td>
							<td><?php echo $dt; ?></td>
							<td><?php echo $productName ?></td>
							<td><?php echo $quantity; ?></td>
							<td>Tk. <?php echo $price; ?></td>
							<td><?php echo $cmrId; ?></td>
							<td><a href="customer_sales.php?custId=<?php echo $cmrId; ?>">View Details</a></td>

							<?php
								if($status=='0') {
							?>
							<td>Shifted Confirm</td>
							<?php
								}elseif ($status =='1') {
							?>
							<td>Pending</td>
							<?php }else{	?>
							<td><a href="?delproid=<?php echo $cmrId; ?>&price=<?php echo $price; ?>&time=<?php echo $dt; ?>">Removed</a></td>
							<?php }	?>
						</tr>
					<?php } ?>						
					</tbody>
				</table>
				<table>
				<tr>
            	<td>
                <input type="button" value="Print" class="btn" onclick="PrintDoc()"/>
            	</td>
            	<td>
                <input type="button" value="Print Preview" class="btn" onclick="PrintPreview()"/>
            	</td>
        		</tr>
				</table>
</div>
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
