<?php
session_start();
//require("header.php");
unset($_SESSION['SESS_LOGGEDIN']);
unset($_SESSION['SESS_USERNAME']);
unset($_SESSION['SESS_USERID']);
session_destroy();
//header("Location: " . $baseref);
echo " <script> window.location='login.php' </script> ";
//require("footer.php");
?>
