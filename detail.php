<?php
$baseref="https://riverdeltabd.com/";
include('inc/header.php');
include('config/db.php');
if(isset($_REQUEST['action'])){
		$action=$_REQUEST['action'];
	}
if(isset($_REQUEST['productId'])){
		$id=$_REQUEST['productId'];
	}
if(isset($_REQUEST['proid'])){
		$proid=$_REQUEST['proid'];
	}
if(isset($_REQUEST['name'])){
		$name=$_REQUEST['name'];
	}
if(isset($_REQUEST['quality'])){
		$qlt=$_REQUEST['quality'];
	}
if(isset($_REQUEST['value'])){
		$value=$_REQUEST['value'];
	}
if(isset($_REQUEST['price'])){
		$price=$_REQUEST['price'];
	}
if(isset($_REQUEST['review'])){
		$review=$_REQUEST['review'];
	}
if(isset($_REQUEST['summary'])){
		$summary=$_REQUEST['summary'];
	}
?>

<?php include ('nav/nav_top.php'); ?>
  

<?php
    if(isset($_GET['proid']) ){        
        $id= preg_replace('/[^-a-zA-Z0-9_]/','',$_GET['proid']);
    }
?>
<?php 
    if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['submit'])){
        $quantity = $_POST['quantity'];
        $addCart  = $ct->addToCart($quantity, $id);
    }
?>
<?php 
    //$cmrId = Session::get("cmrId"); 
    //echo $cmrId; 		
    if($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['compare'])){
    		$productId = $_POST['productId'];
        	$saveWlist = $pd->insertCompareData($productId, $cmrId);
        	
    	}
?>
<?php
$b_date=date("Y-m-d");
$ip=$_SERVER['REMOTE_ADDR'];
	if($action=='review'){
		$sql_r="INSERT INTO review(pid, name, qlt, price, value, review, summary, bdate, ip) VALUES ('$proid','$name','$qlt','$price','$value','$review','$summary','$b_date','$ip')";
		$res_r=mysqli_query($conn,$sql_r);
		if($res_r){
			$mes='?rr=007';
		}else{
			$mes='?rr=008';
		}
	}
//var_dump($sql_r);
?>
<?php 
//echo $action;
    if($action=='wsve'){
        	//$insertCom = $pd->saveWishListData($id, $cmrId);
        	$wquery = "SELECT * FROM tbl_wlist WHERE cmrId='$cmrId' AND productId='$id'";
        	//echo $wquery;
        	$check=mysqli_query($conn, $wquery);
        	$checkrows=mysqli_num_rows($check);
        	if($checkrows>0){
			$msg="<span class='error'>Already Added !</span>";
			//return $msg;
			//echo $wquery;
		    }else{
        	$pquery = "SELECT * FROM tbl_product WHERE productId='$id'";
		    //$result = $this->db->select($pquery)->fetch_assoc();
		    //echo $pquery;
		    $presult=mysqli_query($conn, $pquery);
		    //if($presult){	
		    while($wrow=mysqli_fetch_array($presult)){
				$productId = $wrow['productId'];
				$productName = $wrow['productName'];
				$price = $wrow['price'];
				$image = $wrow['image'];
				
				$query="INSERT into tbl_wlist (cmrId , productId, productName, price, image)
    		    values('$cmrId','$productId','$productName','$price','$image')";
    		    //$inserted_row = $this -> db ->insert($query);
    		    //echo $query;
    		    $inserted_row=mysqli_query($conn,$query);
    		    if ($inserted_row){
					$msg="<span class='success'>Added! Check WishList Page</span>";
					return $msg;
				}else{
					$msg="<span class='error'>Data Not Inserted</span>";
					return $msg;
				}
			}
    	}
    }
    	//echo $pquery;echo $query;
    	
?>
<style>
.thumbnail:hover {
    position:relative;
    top:-25px;
    left:0px;
    width:450px;
    height:auto;
    display:block;
    z-index:999;
    border:0px #ddd solid;
}
</style>

</header>

<!-- HEADER : END -->
<?php
	$getPd = $pd -> getSingleProduct($id);
		if($getPd){
			$result = $getPd -> fetch_assoc();
		}

?> 
<div class="breadcrumb">
	<div class="container">
		<div class="breadcrumb-inner">
			<ul></ul>
			<?php
				$cid=$result['catId'];
				$sql="select catName from tbl_category where catId='$cid'";
				$res=mysqli_query($conn, $sql);
				$row=mysqli_fetch_array($res);
			?>
			<a href="#"><i>Home</i></a> / <a href="#"><i><?php echo $row['catName']; ?></a> / <a href="#"><i><?php echo $result['productName']; ?></i></a>
		
		</div><!-- /.breadcrumb-inner -->
	</div><!-- /.container -->
</div><!-- /.breadcrumb -->

<div class="body-content outer-top-xs">
	<div class='container'>
		<div class='row single-product'>
			<div class='col-md-3 sidebar'>
				<div class="sidebar-module-container">
				<div class="home-banner outer-top-n">
					<img src="assets/images/banners/LHS-banner.jpg" alt="Image">
				</div>		
  
    

				<!-- NEWSLETTER -->
				<div class="sidebar-widget newsletter wow fadeInUp outer-bottom-small outer-top-vs">
					<h3 class="section-title">Newsletters</h3>
					<div class="sidebar-widget-body outer-top-xs">
						<p>Sign Up for Our Newsletter!</p>
				        <form>
				        	 <div class="form-group">
							    <label class="sr-only" for="exampleInputEmail1">Email address</label>
							    <input type="email" class="form-control" id="exampleInputEmail1" placeholder="Subscribe to our newsletter">
							  </div>
							<button class="btn btn-primary">Subscribe</button>
						</form>
					</div>
				</div>
				<!-- NEWSLETTER: END-->

				<!-- Testimonials-->
        		<?php //include('nav/testimonials.php'); ?>

				</div>
			</div><!-- /.sidebar -->




			<div class='col-md-9'>
            <div class="detail-block">
				<div class="row  wow fadeInUp">
                
					     <div class="col-xs-12 col-sm-6 col-md-5 gallery-holder">
    						<div class="product-item-holder size-big single-product-gallery small-gallery">

        	<div id="owl-single-product">
            <div class="single-product-gallery-item" id="slide1">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image']; ?>" class="thumbnail">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image']; ?>"  />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide2">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image1']; ?>" class="thumbnail">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image1']; ?>" />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide3">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image2']; ?>" class="thumbnail">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image2']; ?>" />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide4">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image3']; ?>" class="thumbnail">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image3']; ?>" />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide5">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image4']; ?>" class="thumbnail">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image4']; ?>" />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide6">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image5']; ?>">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image5']; ?>" />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide7">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image6']; ?>">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image6']; ?>" />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide8">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image7']; ?>">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image7']; ?>" />
                </a>
            </div>

            <div class="single-product-gallery-item" id="slide9">
                <a data-lightbox="image-1" data-title="Gallery" href="admin/<?php echo $result['image8']; ?>">
                    <img class="img-responsive" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image8']; ?>" />
                </a>
            </div>

        </div>
        <!-- /.single-product-slider -->


        <div class="single-product-gallery-thumbs gallery-thumbs">

            <div id="owl-single-product-thumbnails">
                <div class="item">
                    <a class="horizontal-thumb active" data-target="#owl-single-product" data-slide="1" href="#slide1">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php echo $result['image']; ?>" />
                    </a>
                </div>

                <div class="item">
                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="2" href="#slide2">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image1']==''){}else{ echo $result['image1']; } ?>"/>
                    </a>
                </div>
                <div class="item">

                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="3" href="#slide3">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image2']==''){}else{ echo $result['image2']; } ?>" />
                    </a>
                </div>
                <div class="item">

                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="4" href="#slide4">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image3']==''){}else{echo $result['image3']; } ?>" />
                    </a>
                </div>
                <div class="item">

                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="5" href="#slide5">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image4']==''){}else{ echo $result['image4']; } ?>" />
                    </a>
                </div>
                <div class="item">
                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="6" href="#slide6">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image5']==''){}else{ echo $result['image5']; } ?>" />
                    </a>
                </div>

                <div class="item">

                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="7" href="#slide7">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image6']==''){}else{ echo $result['image6']; } ?>" />
                    </a>
                </div>
                <div class="item">

                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="8" href="#slide8">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image7']==''){}else{ echo $result['image7']; } ?>" />
                    </a>
                </div>
                <div class="item">

                    <a class="horizontal-thumb" data-target="#owl-single-product" data-slide="9" href="#slide9">
                        <img class="img-responsive" width="85" alt="" src="assets/images/blank.gif" data-echo="admin/<?php if($result['image8']==''){}else{ echo $result['image7']; } ?>" />
                    </a>
                </div>
            </div><!-- /#owl-single-product-thumbnails -->

            

        </div><!-- /.gallery-thumbs -->

    </div><!-- /.single-product-gallery -->
</div><!-- /.gallery-holder -->   
    			
					<div class='col-sm-6 col-md-7 product-info-block'>
						<div class="product-info">
							<h1 class="name"><?php echo $result['productName']; ?></h1>
							
							<div class="rating-reviews m-t-20">
								<div class="row">
									<div class="col-sm-3">
										<div class="rating rateit-small"></div>
									</div>
									<div class="col-sm-8">
										<div class="reviews">
											<a href="#" class="lnk">(13 Reviews)</a>
										</div>
									</div>
								</div><!-- /.row -->		
							</div><!-- /.rating-reviews -->

							<div class="stock-container info-container m-t-10">
								<div class="row">
									<div class="col-sm-2">
										<div class="stock-box">
											<span class="label">Availability :</span>
										</div>	
									</div>
									<div class="col-sm-9">
										<div class="stock-box">
											<span class="value">In Stock</span>
										</div>	
									</div>
								</div><!-- /.row -->	
							</div><!-- /.stock-container -->

							<div class="description-container m-t-20">
								<?php echo $fm->textShorten($result['body'], 350); ?>
							</div>
							<!-- /.description-container -->

							<div class="price-container info-container m-t-20">
								<div class="row">
									

									<div class="col-sm-6">
										<div class="price-box">
											<span class="price">Tk. <?php echo $result['price']; ?></span>
											<span class="price-strike">Tk. <?php echo $result['pricePre']; ?></span>
										</div>
									</div>
                        
									<div class="col-sm-6">
										<!--<div class="favorite-button m-t-10">
											<a class="btn btn-primary" data-toggle="tooltip" data-placement="right" title="Wishlist" href="#">
											    <i class="fa fa-heart"></i>
											</a>
											<a class="btn btn-primary" data-toggle="tooltip" data-placement="right" title="Add to Compare" href="#">
											   <i class="fa fa-signal"></i>
											</a>
											<a class="btn btn-primary" data-toggle="tooltip" data-placement="right" title="E-mail" href="#">
											    <i class="fa fa-envelope"></i>
											</a>
										</div>-->
									</div>

								</div><!-- /.row -->
							</div><!-- /.price-container -->

							<div class="quantity-container info-container">
								<div class="row">
									
									<div class="col-sm-2">
										<span class="label">Qty :</span>
									</div>
									<form action="" method="post">
									<div class="col-sm-2">
										<div class="cart-quantity">
											<div class="quant-input">
								                <input type="number" class="buyfield" name="quantity" value="1"/>

							              </div>
							            </div>
									</div>

									<div class="col-sm-7">
										<i class="fa fa-shopping-cart inner-right-vs"></i>
										<input type="submit" class="btn btn-primary" name="submit" value="ADD TO CART" />
									</div>
									</form>
									<span style="font-size:18px; color:red">
									<?php
										if(isset($addCart)){
											echo $addCart;
										}
									?>
								</span>
								<?php
									if(isset($insertCom)){
										echo $insertCom;
									}
									if(isset($saveWlist)){
										echo $saveWlist;
									}
								?>
								<?php
									$login = Session::get("cuslogin");
										if($login){
								?>
								<div class="col-sm-7" style="height:2px"></div>
								
								<div class="col-sm-7">
								<form action="" method="post">
									<input type="hidden" class="buyfield" name="productId" value="<?php echo $result['productId']; ?>"/>
									<input type="submit" class="btn btn-primary" name="compare" value="Add to Compare"/>
								</form>
								<div style="height:2px"></div>
								    <?php echo $msg; ?>
								<form action="" method="post">
								    <input type="hidden" name="action" value="wsve">
									<input type="hidden" class="buyfield" name="productId" value="<?php echo $result['productId']; ?>"/>
									<input type="submit" class="btn btn-primary" name="wlist" value="Add to Wish List"/>
								</form>	
								</div>			
							</div>
							<?php } ?>	
								</div><!-- /.row -->
							</div><!-- /.quantity-container -->

							

							

							
						</div><!-- /.product-info -->
					</div><!-- /.col-sm-7 -->
				</div><!-- /.row -->
                </div>
				
				<div class="product-tabs inner-bottom-xs  wow fadeInUp">
					<div class="row">
						<div class="col-sm-3">
							<ul id="product-tabs" class="nav nav-tabs nav-tab-cell">
								<li class="active"><a data-toggle="tab" href="#description">DESCRIPTION</a></li>
								<li><a data-toggle="tab" href="#review">REVIEW</a></li>
								<li><a data-toggle="tab" href="#tags">TAGS</a></li>
							</ul><!-- /.nav-tabs #product-tabs -->
						</div>
						<div class="col-sm-9">

							<div class="tab-content">
								
								<div id="description" class="tab-pane in active">
									<div class="product-tab">
										<p class="text"><?php echo $result['body']; ?></p>
									</div>	
								</div><!-- /.tab-pane -->

								<div id="review" class="tab-pane">
									<div class="product-tab">
																				
										<div class="product-reviews">
											<h4 class="title">Customer Reviews</h4>

											<div class="reviews">
												<div class="review">
													<div class="review-title">
														<?php 
														$sql_p="select name, summary,review, qlt from review where pid='$id'";
														$res_p=mysqli_query($conn,$sql_p);
														while($row_p=mysqli_fetch_array($res_p)){
															$name=$row_p['0'];
															$summary=$row_p['1'];
															$review=$row_p['2'];
															$qlt=$row_p['3'];
														?>	
														<span class="summary">
															<b>Reviewer: </b>
															<?php echo $name; ?>	
														</span>
														<p>
															<span class="summary">
															<b>Summary: </b>
															<?php echo $summary; ?>	
														</span>
														<p>
															<span class="summary">
															<b>Review: </b>
															<?php echo $review; ?><br>
															<?php 
															    if($qlt=='5'){
															        echo'<img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star">';
															    }elseif($qlt=='4'){
															        echo'<img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star">';
															    }elseif($qlt=='3'){
															        echo'<img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star">';
															    }elseif($qlt=='2'){
															        echo'<img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star">';
															    }elseif($qlt=='1'){
															        echo'<img src="mrrimg/star-f.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star">';
															    }elseif($qlt==''){
															        echo'<img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star"><img src="mrrimg/star-e.png" height="15px" width="15px" alt="River Delta Bd Star">';
															    }
															?>
														</span>
														<p>
														<hr>
														<?php } ?>
													<span class="date"><i class="fa fa-calendar"></i><span>1 days ago</span></span></div>
													
												</div>
											
											</div><!-- /.reviews -->
										</div><!-- /.product-reviews -->
										

										
										<div class="product-add-review">
											<h4 class="title">Write your own review</h4>
											<div class="review-table">
												<?php 
													if($rr=='007'){
														echo '<h5>Review saved</h5';
													}elseif($rr=='008'){
														echo '<h5>Review not saved</h5>';
													}
												?>
												<div class="table-responsive">
													<form role="form" class="cnt-form" action="" method="post">	
													<table>	
														<thead>
															<tr>
																<th style="width:70px; text-align:center">&nbsp;</th>
																<th style="width:40px; text-align:center">1 star</th>
																<th>2 stars</th>
																<th>3 stars</th>
																<th>4 stars</th>
																<th>5 stars</th>
															</tr>
														</thead>	
														<tbody>
															<tr>
																<td style="width:70px; text-align:center">Quality</td>
																<td style="width:40px; text-align:center"><input type="radio" name="quality" class="radio" value="1"></td>
																<td><input type="radio" name="quality" class="radio" value="2"></td>
																<td><input type="radio" name="quality" class="radio" value="3"></td>
																<td><input type="radio" name="quality" class="radio" value="4"></td>
																<td><input type="radio" name="quality" class="radio" value="5"></td>
															</tr>
															<tr>
																<td style="width:70px; text-align:center">Price</td>
																<td><input type="radio" name="price" class="radio" value="1"></td>
																<td><input type="radio" name="price" class="radio" value="2"></td>
																<td><input type="radio" name="price" class="radio" value="3"></td>
																<td><input type="radio" name="price" class="radio" value="4"></td>
																<td><input type="radio" name="price" class="radio" value="5"></td>
															</tr>
															<tr>
																<td style="width:70px; text-align:center">Value</td>
																<td style="width:40px; text-align:center"><input type="radio" name="value" class="radio" value="1"></td>
																<td><input type="radio" name="value" class="radio" value="2"></td>
																<td><input type="radio" name="value" class="radio" value="3"></td>
																<td><input type="radio" name="value" class="radio" value="4"></td>
																<td><input type="radio" name="value" class="radio" value="5"></td>
															</tr>
														</tbody>
													</table><!-- /.table .table-bordered -->
												</div><!-- /.table-responsive -->
											</div><!-- /.review-table -->
											
											<div class="review-form">
												<div class="form-container">	
													<input type="hidden" name="action" value="review">
													<input type="hidden" name="proid" value="<?php echo $id; ?>">
													
														<div class="row">
															<div class="col-sm-6">
																<div class="form-group">
																	<label for="exampleInputName">Your Name <span class="astk">*</span></label>
																	<?php
																		$nm = Session::get("cmrName");
																		if($nm){
																	?>
																	<input type="text" class="form-control txt" id="exampleInputName" placeholder="" name="name" value="<?php echo $nm; ?>">
																	<?php
																		}else{
																	?>
																	<input type="text" class="form-control txt" id="exampleInputName" placeholder="" name="name">
																<?php } ?>
																</div><!-- /.form-group -->
																<div class="form-group">
																	<label for="exampleInputSummary">Summary <span class="astk">*</span></label>
																	<input type="text" class="form-control txt" id="exampleInputSummary" placeholder="" name="summary">
																</div><!-- /.form-group -->
															</div>

															<div class="col-md-6">
																<div class="form-group">
																	<label for="exampleInputReview">Review <span class="astk">*</span></label>
																	<textarea class="form-control txt txt-review" id="exampleInputReview" rows="4" placeholder="" name="review"></textarea>
																</div><!-- /.form-group -->
															</div>
														</div><!-- /.row -->
														
														<div class="action text-right">
															<button class="btn btn-primary btn-upper">SUBMIT REVIEW</button>
														</div><!-- /.action -->

													</form>
													<!-- /.cnt-form -->
												</div><!-- /.form-container -->
											</div><!-- /.review-form -->

										</div><!-- /.product-add-review -->										
										
							        </div><!-- /.product-tab -->
								</div><!-- /.tab-pane -->

								<div id="tags" class="tab-pane">
									<div class="product-tag">
										
										<h4 class="title">Product Tags</h4>
										<form role="form" class="form-inline form-cnt">
											<div class="form-container">
									
												<div class="form-group">
													<label for="exampleInputTag">Add Your Tags: </label>
													<input type="email" id="exampleInputTag" class="form-control txt">
													

												</div>

												<button class="btn btn-upper btn-primary" type="submit">ADD TAGS</button>
											</div><!-- /.form-container -->
										</form><!-- /.form-cnt -->

										<form role="form" class="form-inline form-cnt">
											<div class="form-group">
												<label>&nbsp;</label>
												<span class="text col-md-offset-3">Use spaces to separate tags. Use single quotes (') for phrases.</span>
											</div>
										</form><!-- /.form-cnt -->

									</div><!-- /.product-tab -->
								</div><!-- /.tab-pane -->

							</div><!-- /.tab-content -->
						</div><!-- /.col -->
					</div><!-- /.row -->
				</div><!-- /.product-tabs -->

			
			</div><!-- /.col -->
			<div class="clearfix"></div>
		</div><!-- /.row -->

    <?php //include('inc/brand_slider.php'); ?>
  </div>
  <!-- /.container --> 
</div>
<!-- FOOTER -->
<?php include('inc/footer.php'); ?>
<!-- FOOTER : END --> 

<!-- JavaScripts placed at the end of the document so the pages load faster --> 
<?php include('inc/java_file.php'); ?>
</body>
</html>