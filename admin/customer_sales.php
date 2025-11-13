<?php include 'inc/header.php';?>
<?php include 'inc/sidebar.php';?>
<?php
$filepath = realpath(dirname(__FILE__));
include_once ($filepath.'/../classes/Customer.php');
?>
<?php
if(isset($_REQUEST['custId'])){
    $custId=$_REQUEST['custId'];
}
//$conn = mysqli_connect("localhost","root","","silkway");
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
define('image', 6);
define('dt', 7);
define('status', 8);

    $sql="select * from tbl_customer where id='$custId'";
    $result = mysqli_query($conn, $sql);
    //var_dump($sql);
?>
<?php
    if(!isset($_GET['custId']) || $_GET['custId']==NULL){
        echo"<script>window.location = 'inbox.php'; </script>";
    }else{
        //$id=$_GET['custId'];
        $id      = preg_replace('/[^-a-zA-Z0-9_]/','',$_GET['custId']);
    }
?>
<?php    
    if($_SERVER['REQUEST_METHOD']=='POST')
    {
       echo"<script>window.location = 'inbox.php'; </script>";
    }
?>
        <div class="grid_10">
            <div class="box round first grid">
                <h2>Customer Details</h2>                
                <?php                     
                    while ($row = mysqli_fetch_array($result)) {    
                        $cid=trim($row[1]);
                        $name=trim($row[2]);   
                        $address=trim($row[3]);
                        $city=trim($row[4]);
                        $zip=trim($row[5]);
                        $phone=trim($row[6]);  
                        $email=trim($row[7]);
                ?>
               <div class="block copyblock"> 
                 <form action="" method="post">
                    <table class="form">					
                        <tr>
                            <td>Name</td>
                            <td>
                                <input type="text" readonly="readonly" value="<?php echo $name; ?>" class="medium" />
                            </td>
                        </tr>
                        <tr>
                            <td>Address</td>
                            <td>
                                <input type="text" readonly="readonly" value="<?php echo $address; ?>" class="medium" />
                            </td>
                        </tr>
                        <tr>
                            <td>City</td>
                            <td>
                                <input type="text" readonly="readonly" value="<?php echo $city; ?>" class="medium" />
                            </td>
                        </tr>
                        <tr>
                            <td>ZipCode</td>
                            <td>
                                <input type="text" readonly="readonly" value="<?php echo $zip; ?>" class="medium" />
                            </td>
                        </tr>
                        <tr>
                            <td>Phone</td>
                            <td>
                                <input type="text" readonly="readonly" value="<?php echo $phone; ?>" class="medium" />
                            </td>
                        </tr>
                        <tr>
                            <td>Email</td>
                            <td>
                                <input type="text" readonly="readonly" value="<?php echo $email; ?>" class="medium" />
                            </td>
                        </tr>
						<tr> 
                            <td>
                                <input type="submit" name="submit" Value="OK" />
                            </td>
                        </tr>
                    </table>
                    </form>
                    <?php
                           }
                    ?>
                </div>
            </div>
        </div>
<?php include 'inc/footer.php';?>