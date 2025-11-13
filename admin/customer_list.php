<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>
<?php include('../classes/Category.php');?>
<?php  
    $cat= new Category();
    if(isset($_GET['delcus'])){
    	$id=$_GET['delcus'];
    	$delCus=$cat->delCusById($id);
    }
?>
        <div class="grid_10">
            <div class="box round first grid">
                <h2>Customer List</h2>
                <div class="block">    
                <?php
                	if(isset($delCus)){
                		echo $delCus;
                	}
                ?>    
                    <table class="data display datatable" id="example">
					<thead>
						<tr>
							<th>Serial No.</th>
							<th>Name</th>
							<th>Address</th>
							<th>Pass</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody>
						<?php
							$getCat = $cat ->getAllCus();
							if($getCat){
								$i = 0;
								while($result= $getCat->fetch_assoc()){
									$i++							
						?>
						<tr class="odd gradeX">
							<td><?php echo $i; ?></td>
							<td><?php echo $result['name']; ?></td>
							<td><?php echo $result['address']; ?></td>
							<td><?php echo $result['mk']; ?></td>
							<td><a href="cusedit.php?cusid=<?php echo $result['id']?>">Edit</a> || <a onclick="return confirm('Are you sure to delete it?')" href="?delcus=<?php echo $result['id']?>">Delete</a></td>
						</tr>
						<?php }} ?>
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

