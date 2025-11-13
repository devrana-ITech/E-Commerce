<html><head><title>Logout | River Delta Bd</title></head>
<body>
<?php
session_start();
session_destroy();
echo " <script> window.location='index.php' </script> ";
?>
</body>
</html>