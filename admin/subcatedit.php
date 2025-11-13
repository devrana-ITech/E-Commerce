<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>
<?php include('../classes/SubCategory.php');?>
<?php
    if(!isset($_GET['subcatid']) || $_GET['subcatid']==NULL){
        echo"<script>window.location = 'subcatlist.php'; </script>";
    }else{
        $id=$_GET['subcatid'];
    }
?>
<?php 
    $subcat= new SubCategory();
    if($_SERVER['REQUEST_METHOD']=='POST')
    {
        $subcatName=$_POST['subcatName'];
        $updatesubCat=$subcat->subcatUpdate($subcatName, $id);
    }
?>
        <div class="grid_10">
            <div class="box round first grid">
                <h2>Update Sub-Category</h2>
                <?php
                    if(isset($updatesubCat)){
                        echo $updatesubCat;
                    }
                ?>
                <?php
                    $getsubCat = $subcat->getsubCatById($id);
                    if($getsubCat){
                        while($result = $getsubCat->fetch_assoc()){                    
                ?>
               <div class="block copyblock"> 
                 <form action="" method="post">
                    <table class="form">					
                        <tr>
                            <td>
                                <input type="text" name="subcatName" value="<?php echo $result['subcatName']; ?>" class="medium" />
                            </td>
                        </tr>
						<tr> 
                            <td>
                                <input type="submit" name="submit" Value="Update" />
                            </td>
                        </tr>
                    </table>
                    </form>
                    <?php
                            }
                    }
                    ?>
                </div>
            </div>
        </div>
<?php include 'inc/footer.php';?>