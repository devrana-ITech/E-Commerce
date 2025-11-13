<?php
/*
Author: Md. Masud Ali Reza
*/
//$conn = mysqli_connect("localhost","innovationhub_mrr","@iSmilla*","innovationhub_reezraiyan");
$conn = mysqli_connect("localhost","root","","dhakam");
// Check connection
if (mysqli_connect_errno())
  {
  echo "Failed to connect to MySQL: " . mysqli_connect_error();
  }
?>