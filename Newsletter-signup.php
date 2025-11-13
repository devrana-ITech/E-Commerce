<?php 
//$user = "rr";  
//$password = "2iSmill@h";  
//$host = "localhost";  
//$dbase = "mrr";  
//$table = "newsletter";  

$dbc = mysqli_connect("localhost","riverdeltabd_rdb","2isMill@h*","riverdeltabd_rdb");
//$dbc = mysqli_connect("localhost","root","","riverdeltabd");
// Check connection
if (mysqli_connect_errno())
  {
  echo "Failed to connect to MySQL: " . mysqli_connect_error();
  }
 
$first_name= $_POST['firstname']; 
$last_name= $_POST['lastname']; 
$email= $_POST['email']; 
  
  
// Connection to DBase  
//$dbc= mysqli_connect($host,$user,$password, $dbase)  
//or die("Unable to select database"); 
$bdate=date("Y-m-d");
$ip=$_SERVER['REMOTE_ADDR'];
 
$query= "INSERT INTO newsletter (first_name,last_name,email,bdate,ip,flag) VALUES ('$first_name', '$last_name', '$email','$bdate','$ip','1')"; 
var_dump($query);
$res=mysqli_query($dbc, $query) ;
//or die ("Error querying database"); 
if($res){
  echo " <script> window.location='index.php?f_action=007' </script> ";
//echo 'You have been successfully added.' . '<br>'; 
}else{
    echo 'error in insertion!!!';
}
 
mysqli_close($dbc); 
 
?>