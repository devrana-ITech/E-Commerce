<?php
/*
Author: Md. Masud Ali Reza
*/
$conn = mysqli_connect("localhost","riverdeltabd_rdb","2isMill@h*","riverdeltabd_rdb");
$con = mysqli_connect("localhost","riverdeltabd_rdb","2isMill@h*","riverdeltabd_rdb");
//$conn = mysqli_connect("localhost","root","","presc");
// Check connection
if (mysqli_connect_errno())
  {
  echo "Failed to connect to MySQL: " . mysqli_connect_error();
  }
?>