<?php include('inc/header.php'); ?>
<?php include('config/db.php'); ?>
<?php include ('nav/nav_top.php'); ?>
<?php
	if(isset($_REQUEST['f_action'])){
		$f_action=$_REQUEST['f_action'];
	}
	if(isset($_REQUEST['MasterKey'])){
		$MasterKey=$_REQUEST['MasterKey'];
	}
	if(isset($_REQUEST['search'])){
    $search=$_REQUEST['search'];
    }
	if(isset($_REQUEST['MasterKey_1'])){
		$MasterKey_1=$_REQUEST['MasterKey_1'];
	}
	if($f_action=='search'){	
				    $query_1 = "select * from tbl_product where productName like '%$search%'";
				    //echo $query_1;
					$res_1=mysqli_query($conn, $query_1);
	while($row_1=mysqli_fetch_array($res_1)){
	$MasterKey=$row_1['catId'];
	//echo $MasterKey;
	}
	}
	
	if($f_action=='b'){
	   $sql_b="select catId from tbl_product where brandId='$MasterKey'"; 
	   $res_b=mysqli_query($conn, $sql_b);
	while($row_b=mysqli_fetch_array($res_b)){
	$cid=$row_b['catId'];
	}
	}
	if($f_action=='b'){
	    $sql_cat="select catName from tbl_category where catId='$cid'";
	}else{
	    $sql_cat="select catName from tbl_category where catId='$MasterKey'";
	    //echo $sql_cat;
	}
	$res_cat=mysqli_query($conn, $sql_cat);
	while($row_cat=mysqli_fetch_array($res_cat)){
	$cn=$row_cat['0'];
	//echo $cn;
	}
	
	//brand name
		if($f_action=='b'){
	    $sql_brand="select brandName from tbl_brand where brandId='$MasterKey'";
	    $res_brand=mysqli_query($conn, $sql_brand);
	    while($row_brand=mysqli_fetch_array($res_brand)){
	    $brandn=$row_brand['brandName'];
	    }
		}
	
	//end of brand name
	//echo $cn;
	//var_dump($sql_cat);
?>

<div class="body-content" style="background-color:#ddd;">
	<div class="container">
		<div style="height:15px"></div>
		<div class="breadcrumb-inner">
			<i><a href="<?php echo $baseref;?>">Home</a> /  
				<?php
				//echo $f_action;
				if ($f_action=='all'){
					echo' Products from all Categories';
				}else if ($f_action=='sub'){
					echo'<a href="all-pro-cat.php?MasterKey='.$MasterKey.'">';echo $cn; echo'</a>'; echo':&nbsp;'; echo $MasterKey_1;
				}else if ($f_action=='belt'){
					echo'<a href="all-pro-cat.php?MasterKey=35>';echo 'Leather Products'; echo'</a>'; echo':&nbsp;'; echo 'Belts';
				}else if ($f_action=='wallet'){
					echo'<a href="all-pro-cat.php?MasterKey=35>';echo 'Leather Products'; echo'</a>'; echo':&nbsp;'; echo 'Wallets';
				}else if ($f_action=='baby_toy'){
					echo 'Baby Toys'; echo':&nbsp;'; echo 'All Exclusive';
				}else if ($f_action=='all-womens-fashion'){
					 echo "Women's "; echo'&nbsp;'; echo 'Wear';
				}else if ($f_action=='all-medical-products'){
					echo 'All Medical'; echo'&nbsp;'; echo 'Accessories';
				}else if ($f_action=='b'){
					echo'<a href="all-pro-cat.php?MasterKey='.$MasterKey.'">';echo $cn; echo'</a>'; echo':&nbsp;/ <b>'; echo $brandn;echo'</b>';
				}else{				
					if(!$cn) {
						echo 'Not Found';
						}else{ echo $cn;} ; 
				}
				?>
			</i>
		</div>
		<div style="height:15px"></div>
		<div class="checkout-box faq-page">
			<div class="row">
				<div class="col-md-12">
					<h2 class="heading-title"> 
					<?php 
						if ($f_action=='all'){
							echo' Products from all Categories';
						}else if ($f_action=='sub'){
							echo'<a href="all-pro-cat.php?MasterKey='.$MasterKey.'">';echo $cn; echo'</a>';echo':&nbsp;'; echo $MasterKey_1;
						}else if ($f_action=='all-womens-exclusive'){
					        echo "Women's Exclusive"; echo'&nbsp;'; echo 'Wear';
						}else if ($f_action=='all-womens-fashion'){
					        echo "Women's "; echo'&nbsp;'; echo 'Wear';
						}else if ($f_action=='all-medical-products'){
					        echo "All Medical"; echo'&nbsp;'; echo 'Accessories';
						}else if ($f_action=='belt'){
							echo'<a href="all-pro-cat.php?MasterKey=35">';echo 'Leather Products'; echo'</a>';echo':&nbsp;'; echo 'Belts';
						}else if ($f_action=='wallet'){
							echo'<a href="all-pro-cat.php?MasterKey=35">';echo 'Leather Products'; echo'</a>';echo':&nbsp;'; echo 'Waletts';
						}else{				
						if(!$cn) {
						echo'<h3>Your Search Result:</h3>';
						echo 'Searching Products not Found';
						}else{ 
						    echo'Your Search Result:';
						    //echo $cn;
						    }  
						}
					?>
					</h2>
					<div class="panel-group checkout-steps" id="accordion">
						<!-- checkout-step-01  -->
<div class="panel panel-default checkout-step-01">	

	<div id="collapseOne" class="panel-collapse collapse in">

		<!-- panel-body  -->
	    <div class="panel-body">
	    	<!-- product display -->	
	    	<script type="text/javascript" src="imageGallery/js/jquery.js"></script>
			<script type="text/javascript" src="imageGallery/js/thickbox.js"></script>
			<link rel="stylesheet" href="imageGallery/css/thickbox.css" type="text/css" media="screen" />
			<link href="imageGallery/css/style.css" rel="stylesheet" type="text/css" />

			<?php
				if($f_action=='all'){
					$query_1 = "SELECT * FROM tbl_product order by catId DESC";
				}else if($f_action=='search'){	
				    $query_1 = "select * from tbl_product where productName like '%$search%'";
				    
				}else if($f_action=='all-womens-exclusive'){	
				    $query_1 = "select * from tbl_product where type='5'";
				    echo"<h3>All Exclusive Products of Women's Fashion</h3>";
				}else if($f_action=='sub'){	
					$query_1 = "SELECT * FROM tbl_product where catId='$MasterKey' and subcatName='$MasterKey_1'";
				}else if($f_action=='b'){	
					$query_1 = "SELECT * FROM tbl_product where brandId='$MasterKey'";
				}else if($f_action=='belt'){	
					$query_1 = "SELECT * FROM tbl_product where subcatName='belt'";
				}else if($f_action=='wallet'){	
					$query_1 = "SELECT * FROM tbl_product where subcatName='wallet'";
				}else if($f_action=='all-womens-exclusive'){	
					$query_1 = "SELECT * FROM tbl_product where type='5'";
				}else if($f_action=='all-womens-fashion'){	
					$query_1 = "SELECT * from tbl_product where catId='28' and type IN(1,2,3,4) ORDER BY productId DESC";
				}else if($f_action=='all-medical-products'){	
					$query_1 = "SELECT * FROM tbl_product where catId='33'";
				}else{	
					$query_1 = "SELECT * FROM tbl_product where catId='$MasterKey' order by catId DESC";
				}
				//var_dump($query_1);
				$result_1=mysqli_query($conn,$query_1); 
					while($row_1 = mysqli_fetch_array($result_1))
					{					
						$pname=$row_1['productName'];
						$image=$row_1['image'];
						$price=$row_1['price'];
						$cat=$row_1['catId'];
						$proid=$row_1['productId'];
			 
			 //$pb= '$pname..$brandn';

				echo '<div id="container" style="border:1px solid #333;text-align:center; width:190px; height:270px">
				<div id="top">'.$pname.'</div>
				<div style="height:10px"></div>
			  			<div id="thumbnail" style="text-align:center;">
			  			<table style="width:91%; border:1px solid #D90000">
			  			<tr><td align="center">
			  			<td style="text-align:center">
			  			<a href="detail.php?proid=' .$proid.'&catId=' .$cat.'&action=">
			  			<img src="'.$baseref.'admin/'. $image .'" width="135" height="160" alt="'.$pname.'" valign="middle" border="0"/></a>
			  			</td></tr></table>
			  			</div>  		   
			  		    
			  		    <div style="height:45px"></div>
			  		    <div id="infor" style="text-align:left">  		    
			  		    <table width="90%"><tr><td align="center" width="50px" height="10px" style="border: solid 1px #BE1035;">
			  		    <a href="detail.php?proid=' .$proid.'&catId=' .$cat.'">DETAILS</a>
			  		    </td>
			  		    <td width="10px">&nbsp;</td>
			  		    <td width="10px" align="right">Tk.' .$price.'</td>
			  		    <td width="10px">&nbsp;</td>
			  		    </tr>
			  		    </table>
			  		    </a>
			  		    </div>					  
				</div>';
			?>
			<?php } ?>
		<!-- end of product display -->	
		</div>
		<!-- panel-body  -->
	</div>
</div>
</div>
</div></div></div></div>
<div style="height:20px"></div>
<?php include('inc/footer.php'); ?>
<?php include('inc/java_file.php'); ?>
</body>
</html>