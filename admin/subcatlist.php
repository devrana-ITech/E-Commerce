<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>
<?php include('../classes/SubCategory.php');?>
<?php  
    $subcat= new SubCategory();
    if(isset($_GET['delsubcat'])){
    	$id=$_GET['delsubcat'];
    	$delsubCat=$cat->delsubCatById($id);
    }
?>
        <div class="grid_10">
            <div class="box round first grid">
                <h2>Sub-Category List</h2>
                <div class="block">    
                <?php
                	if(isset($delsubCat)){
                		echo $delsubCat;
                	}
                ?>    
                    <table class="data display datatable" id="example">
					<thead>
						<tr>
							<th>Serial No.</th>
							<th>Sub-Category Name</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody>
						<?php
							$getsubCat = $subcat ->getAllsubCat();
							if($getsubCat){
								$i = 0;
								while($result= $getsubCat->fetch_assoc()){
									$i++							
						?>
						<tr class="odd gradeX">
							<td><?php echo $i; ?></td>
							<td><?php echo $result['subcatName']; ?></td>
							<td><a href="subcatedit.php?subcatid=<?php echo $result['subcatId']?>">Edit</a> || <a onclick="return confirm('Are you sure to delete it?')" href="?delsubcat=<?php echo $result['subcatId']?>">Delete</a></td>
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

