<?php
	include('../config/config.php');
	//include('../path.php');
	if(isset($_REQUEST['f_action'])){
		$f_action=$_REQUEST['f_action'];
	}
include('../header_footer/header.php');
?>
<div>
<link href="../Content/optcss/1.css" rel=stylesheet>
<link href="../css/Other/GoogleMap.min.css" rel=stylesheet>
<link href="../css/Other/modifiedGallery.min.css" rel=stylesheet>
<link href="../css/Other/paralaxBackground.min.css" rel=stylesheet>
<link href="../css/Other/TopHeader.min.css" rel=stylesheet>
<link href="../css/Other/ButtonStyle.min.css" rel=stylesheet>
<link href="../css/Other/index_tabStyles.min.css" rel=stylesheet>
<div ng-app=indeApp>
<section id=slider>
<div class=row style=padding-bottom:6px>
<div class="col-lg-12 col-md-12">
<div class=slider_area>
<div id=slides style="max-height:520px !important">


</div>
</div>
</div>
</div>
	
</section>
<br>
<div>
<div class=body-content ng-controller=IndexcontentController>
	<div class=container>
		
	</div>
		

	<section id=ourCourses>
		<div class=container>
			<div class=postStyle>
			<?php 
			//echo $f_action;
				if ($f_action=="about"){
					echo'<h2 class=title_two>About River Delta Bd</h2>';
				}else if ($f_action=="mission_vision"){
					echo'<h2 class=title_two>Mission Vision</h2>';
				}else if ($f_action=="technology"){
					echo'<h2 class=title_two>Technology which we are using</h2>';
				}else if ($f_action=="products"){
					echo'<h2 class=title_two>Our Products</h2>';
				}else if ($f_action=="services"){
					echo'<h2 class=title_two>Our Services</h2>';
				
				}else if ($f_action=="bp"){
					echo'<h2 class=title_two>Value for Business Partner</h2>';
				}else if ($f_action=="clients"){
					echo'<h2 class=title_two>Our Clients</h2>';
				}else if ($f_action=="contactus"){
					echo'<h2 class=title_two>Here you go</h2>';
				}else if ($f_action=="message"){
					echo'<h2 class=title_two>Message</h2>';
				}else if ($f_action=="ecom_development"){
					echo'<h2 class=title_two>eCommerce Web Solution</h2>';
				}else if ($f_action=="web_development"){
					echo'<h2 class=title_two>Web Development</h2>';
				}else if ($f_action=="writeus"){
					echo'<h2 class=title_two>Please drop your message here</h2>';
				}else if ($f_action=="web_development"){
					echo'<h2 class=title_two>Web Site Development</h2>';
				}
			?>
							
			</div>
		<br>
<div class=postStyle>
	<div class=row>
		<div class="col-lg-12 col-md-12">	
<?php 
	if ($f_action=="about"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
We are the pioneer in online shopping in Bnagladesh, We are always try to reach our clients in a short time and try to serve them the best. You may visit our Company owners by the 
following link below:
<p align="left"><a href="https://ahmmostafakamal.com">Dr AHM Mostafa Kamal</a></p>
<p align="left"><a href="http://masudalireza.com">Md Masud Ali Reza</a></p>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
We offer quality online based software/web services to medium and small sized businesses to compete in today’s digital world. We possess the experience and expertise to help web entrepreneurs reach their customers across the digital space. Our core objective is to help business owners in establishing their online presence without the overbearing challenges posed by technology. 
We believe in minimizing the effort from the client and maximizing the value of services delivered. We are providing the Digital Marketing to promote your business in the world with a short time.<br><br>
River Delta Bd is a leading, highly innovative software house, systems integrator and technology provider, established to provide leading edge intelligent technical solutions and consulting 
services to businesses, organizations and government 
in order to allow the efficient and effective secure access and communication with various heterogeneous information resources and services, anytime and anywhere.
</p>
<?php			
	}else if ($f_action=="mission_vision"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
Established to deliver leading edge ubiquitous secure technologies, intelligent technical solutions and consulting services to businesses, 
organizations and governmental bodies, RDB was founded with the vision to enable "secure access to any service, data and information anytime, anywhere"“, 
providing its customers and business partners with robust, extensible and customizable security-enhanced solutions for information sharing, 
data exchange, services invocation and communication.
</p>
<?php
	}else if ($f_action=="technology"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
We build websites with cutting edge technology, like latest cutting-edge technologies like AngularJS WordPress, Joomla, Ruby on Rails,HTML5, CSS3, Bootstrap, PHP, JavaScript, React JS, jQuery,MySQL,MongoDB, PostgreSQL,Symfony,Laravel etc.

</p>
<?php
	}else if ($f_action=="products"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
We offer quality online based software/web services to medium and small sized businesses to compete in today’s digital world. We possess the experience and expertise to help web entrepreneurs reach their customers across the digital space. Our core objective is to help business owners in establishing their online presence without the overbearing challenges posed by technology. 
We believe in minimizing the effort from the client and maximizing the value of services delivered.
</p>
<?php
	}else if ($f_action=="web_development"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
We are here to develop your Personal Website or any Company website (Static or Dynamic), It is very Simple, Clean and Affordable web designs</br></br>
RDB is offering Personal web site developing in a very cheap rate, contact us now: 01632327672 or 01718133080, or mail us <a href="info@riverdeltabd.com">info@riverdeltabd.com</a> or drop your message at the following link:<a href="https://riverdeltabd.com/contents/?f_action=writeus">Drop the message</a>.
</p>
<?php
	}else if ($f_action=="services"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
We offer quality online based software/web services to medium and small sized businesses to compete in today’s digital world. We possess the experience and expertise to help web entrepreneurs reach their customers across the digital space. Our core objective is to help business owners in establishing their online presence without the overbearing challenges posed by technology. 
We believe in minimizing the effort from the client and maximizing the value of services delivered.
<div align=center class="wow fadeInDown animated">	
			<div class=row>
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="<?php echo $baseref; ?>contents?f_action=web_development">
					 <div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style=height:60px;width:60px; alt="Department of CSE">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Web Development</font></h4>
					</div>
					</a>
				 </div>
				 <div class="col-md-3 no-padding">
				 	<a href="<?php echo $baseref; ?>contents?f_action=ecom_development">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/ecom.png" style="height:60px;width:60px;" alt="Department of EEE">
						<hr class=divider>
						<h4 class=title><font face="Kreon">e-Commerce Development</font></h4>
					</div>
					</a>
				 </div>
			</div>
</div>
</p>
<?php
	}else if ($f_action=="message"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
Our team operates with enthusiasm and flexibility. We are focused on our customers, being their reliable partner for IT services and solutions, working together on a partnership basis, helping them face the challenges of the modern times.
</p>
</p>
<?php
	}else if ($f_action=="bp"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
We offer quality online based software/web services to medium and small sized businesses to compete in today’s digital world. We possess the experience and expertise to help web entrepreneurs reach their customers across the digital space. Our core objective is to help business owners in establishing their online presence without the overbearing challenges posed by technology. 
We believe in minimizing the effort from the client and maximizing the value of services delivered.
</p>
<?php
	}else if ($f_action=="writeus"){
?>
<link rel='stylesheet' href='http://fonts.googleapis.com/css?family=Kreon:300,400,700'> 
<table width="100%" cellspacing="0" cellpadding="5" style="border:0px solid #0D2B4C; border-radius:6px;">
<tr><td align="center" valign="middle">
	<table width="96%" cellspacing="0" cellpadding="5" style="border:0px solid #0D2B4C; font-size:11.5pt; font-family:kreon; border-radius:6px;">
		<tr>
		<td colspan="3" style="color:#000000; text-align:center">
		<p align="justify">
		<iframe src="https://www.riverdeltabd.com/feedback" height="600px" width="100%" style="border:0px solid #dddddd;"></iframe>			
		</p>
		<tr><td colspan="3" height="7px"></td></tr>
	</table>			
</td></tr>
</table>
<?php
	}else if ($f_action=="clients"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
<div align=center class="wow fadeInDown animated">	
			<div class=row>
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.ptequestions.org/" rel="NOFOLLOW">
					 <div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style=height:60px;width:60px; alt="PTE-Australia">
						<hr class=divider>
						<h4 class=title><font face="Kreon">PTE-Australia</font></h4>
					</div>
					</a>
				 </div>
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://persiangrillalbury.delivery/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/ecom.png" style="height:60px;width:60px;" alt="Persian Grill Albury-Australia">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Persian Grill Albury-Australia</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://headwayconsultants.org/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Headway Consultants">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Headway Consultants</font></h4>
					</div>
					</a>
				 </div>
				<div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://english-guru.net/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="English Guru">
						<hr class=divider>
						<h4 class=title><font face="Kreon">English Guru</font></h4>
					</div>
					</a>
				 </div><br>
				 <div style="height:25px"></div>
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.astldeda.com/ideal/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Ideal Driving School-USA">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Ideal Driving School-USA</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://headwayconsultants.org/khasmujaddidia/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Khas Mujaddedia">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Khas Mujaddedia</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://eduglobal.com.au/">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Edu Global">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Edu Global</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://headwayconsultants.org/journal_v1/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Headway Journal">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Headway Journal</font></h4>
					</div>
					</a>
				 </div>
				 <div style="height:25px"></div>
				 
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.amarshopnobd.com/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/ecom.png" style="height:60px;width:60px;" alt="Amar Shopno Online Shoppin">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Amar Shopno Online Shopping</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.ngpaf.com/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Department of EEE">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Next Generation Power</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://astldeda.com/">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Atlanta Steel and Technologies Limite">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Atlanta Steel and Technologies Limited</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.knithorizon.com/">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Knit Horizon">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Knit Horizon</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.bindubazar.com/">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/ecom.png" style="height:60px;width:60px;" alt="Bindu">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Bindu</font></h4>
					</div>
					</a>
				 </div>
				 
				 <div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.sm-apparelsbd.com/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="SM-Apparel">
						<hr class=divider>
						<h4 class=title><font face="Kreon">SM-Apparels</font></h4>
					</div>
					</a>
				</div>
				<div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://myenglishguru.org/" rel="NOFOLLOW">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="My English Guru">
						<hr class=divider>
						<h4 class=title><font face="Kreon">My English Guru</font></h4>
					</div>
					</a>
				</div>
				<div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://www.ijarronline.com/">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Online Journal">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Online Journal-Journal of Literature</font></h4>
					</div>
					</a>
				</div>
				
				<div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="http://lmjonline.org/">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/web.png" style="height:60px;width:60px;" alt="Online Journal">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Online Journal-Leadership Management</font></h4>
					</div>
					</a>
				</div>
				<div class="col-md-3 no-padding"  style="padding-bottom:10px">
				 	<a href="https://ahmmostafakamal.com/">
				 	<div class=cards style="background-color:#021E5A; text-align:center">
						<img src="../mrrimg/drkamal.png" style="height:60px;width:60px;" alt="Dr. AHM Mostafa Kamal">
						<hr class=divider>
						<h4 class=title><font face="Kreon">Dr. AHM Mostafa Kamal</font></h4>
					</div>
					</a>
				</div>
				 
			</div>
</div>
</p>

<?php
	}else if ($f_action=="web_development"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
RDB, a professional Web Development Company Bnagladesh, is also known as the most reliable offshore Web Development Agency in UK, USA & Australia. 
We have created a space for itself in the global Website market not only because of its quality but also for its timely delivery and customer support. 
We proudly say that our great reputation and proven trust is the best asset for us. By synchronizing the latest technologies of web development, web designing and web promotion, 
with the requirements of target audiences and cost reducing techniques, RDB is in a position to claim leadership in Web Development Company.
</p>
<?php
	}else if ($f_action=="ecom_development"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
E-commerce is an emerging face of the business world. E-commerce websites are suites of applications carefully interlinked to allow smooth flow of the whole gamut of 
shopping activity by the customer. Our custom ecommerce website design solutions will enable you to run an ecommerce website on the internet in a user friendly manner. 
Where else can you reach an unlimited audience while keeping underlying costs low by automating sales processes and cutting conventional shop keeping costs? 
<br><br>
RDB is a provider of comprehensive eCommerce web site design solutions to clients throughout UK, Australia and the United States. RDB's E-Commerce Solutions Center for more info 
and to find out whether a custom E-Commerce website is right for you. Powered by Open Source technologies, our eCommerce website design solutions offer maximum flexibility, 
allowing you to own your own eCommerce website solution. RDB is familiar with multiple E-Commerce engines such as CS Cart, Magento, X-Cart, various E-Commerce WordPress plug-ins, 
and many others.
<br><br>
Our expert team capable to assist you with all kinds of ecommerce solutions then be it an entry-level ecommerce system or a turnkey system for Ecommerce.

</p>
<?php
	}else if ($f_action=="contactus"){
?>
<p align="justify" style="font-family: Kreon; font-size:12.5pt">
Contact us
</p>
<?php
	}
?>		
		</div>
	</div>
<div>
	<div align=center class="wow fadeInDown animated">
	<div class=row>
		<div class="col-md-3 no-padding"  style="padding-bottom:10px">
		</div>
	</div>
	</div>
</div>


</section>
<section class=portfolio_break2>
	<div class="row mapLocation">
		<div class=col-md-1></div>
			<div class=col-md-3>
				<div style=font-size:16px>
					<p class=headerText style="font-size:35px;font-weight:bold; color:yellow">
					<font face="times">Prime University</font>
					<p style="font-size:17px;font-weight:bold;color:yellow">Located at:</p>
						<hr style="border:1px white solid">
							<div style="line-height:18px">
								<p style="font-weight:bold; color:yellow">Azimpur
								<p style="font-weight:bold; color:yellow">Babupura, Lalbag, Dhaka
								<p style="font-weight:bold; color:yellow">Bangladesh								
								<p style="font-weight:bold; color:yellow">Mobile :  +01771 133080,+8801632 327672
								<p style="font-weight:bold; color:yellow">E-mail :<a href="info@riverdeltabd.com">info@riverdeltabd.com</a>
								</p>																																								</div>
				</div>
			</div>
			<div class=col-md-7>
				<div id=map_wrapper>
					<div><img src="<?php echo $baseref; ?>mrrimg/map.jpg"></div>
				</div>
			</div>
		<div class=col-md-1></div>
	</div>
</section>
</div>
</div>
</div>
<hr>
</div>
<?php
	include('../header_footer/footer.php');
?>
<a href="https://smallseotools.com/visitor-hit-counter/" target="_blank" title="Visitor Hit Counter">
<img src="https://smallseotools.com/counterDisplay?code=17297ea875bf92402193a9038ba41f02&style=0010&pad=9&type=ip&initCount=152000000"  title="Visitor Hit Counter" Alt="Visitor Hit Counter" border="0">
</a>
<!-- === END FOOTER === -->
<!-- Global site tag (gtag.js) - Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=UA-118994588-1"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'UA-118994588-1');
</script>


<script src="bundles/scripts/mrr1.js?v=2Uzd2CwwlYd7HrGgRJ8tsS0tyovRnHlPToJYB6GknhY1"></script>
<script defer src="Scripts/SmoothScroll.min.js"></script>
<!--
<script defer src=https://cdn.rawgit.com/pguso/jquery-plugin-circliful/master/js/jquery.circliful.min.js></script>
-->
<script defer src="Scripts/jquery.circliful.min.js"></script>
<script defer src="Scripts/Other/MapScript.min.js"></script>
<script src="Scripts/Other/indexScript.js"></script>
<script src="Scripts//angular/angular.min.js"></script>
<script src="Scripts/angular/angular-resource.min.js"></script>
<script src="Scripts/angular/homeIndex.config.js"></script>
<script src="Scripts/angular/common.config.js"></script>
<script src="Scripts/angular/ndexContent.ctrl.js"</script>
<script src="Scripts/angular/indexContent.service.js"></script>