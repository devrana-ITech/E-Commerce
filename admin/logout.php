<html><head><meta http-equiv="Content-Type" content="text/html; charset=utf-8"><title>Logout | River Delta Bd</title></head>
<body>
<?php
session_start();
session_destroy();
echo " <script> window.location='login.php' </script> ";
?>
</body>
</html>