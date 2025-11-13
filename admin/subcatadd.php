<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>
<?php include('../classes/SubCategory.php');?>
<?php include('../config/db.php');?>
<?php 

    $subcat= new SubCategory();
    if($_SERVER['REQUEST_METHOD']=='POST')
    {
        $subcatName=$_POST['subcatName'];
        $insertsubCat=$subcat->subcatInsert($subcatName);
    }
?>
        <div class="grid_10">
            <div class="box round first grid">
                <h2>Add New Sub-Category</h2>
                <?php
                    if(isset($insertsubCat)){
                        echo $insertsubCat;
                    }
                ?>
               <div class="block copyblock"> 
                 <form action="subcatadd.php" method="post">
                    <table class="form">
                        <tr>
                            <td>
                                <?php
                                    $catsql="select distinct catName from tbl_category";
                                    $catres=mysqli_query($conn, $catsql);                                    
                                ?>
                                <select name="catName" class="medium">
                                    <option selected value="">--Selelc any--</option>
                                    <?php
                                        while ($catrow=mysqli_fetch_array($catres)){
                                    ?>
                                    <option selected value="<?php echo $catrow['catName']?>"><?php echo $catrow['catName']?></option>
                                    <?php } ?>
                                </select>
                            </td>
                        </tr>					
                        <tr>
                            <td>
                                <input type="text" name="subcatName" placeholder="Enter Sub-Category Name..." class="medium" />
                            </td>
                        </tr>
						<tr> 
                            <td>
                                <input type="submit" name="submit" Value="Save" />
                            </td>
                        </tr>
                    </table>
                    </form>
                </div>
            </div>
        </div>
<?php include 'inc/footer.php';?>