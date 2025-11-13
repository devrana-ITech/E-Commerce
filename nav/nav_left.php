<div class="side-menu animate-dropdown outer-bottom-xs">
          <div class="head"><i class="icon fa fa-align-justify fa-fw"></i> Categories</div>
          <nav class="yamm megamenu-horizontal">
		  <?php
			$nsql="select distinct catName, catId from tbl_category order by catName ASC LIMIT 8";
			$nre=mysqli_query($conn, $nsql);
			while($nrw=mysqli_fetch_array($nre)){
		  ?>
            <ul class="nav">
              <li class="dropdown menu-item"> <a href="all-pro-cat.php?MasterKey=<?php echo $nrw[1]; ?>&MasterKey_1=&f_action=" class="dropdown-toggle">
			  <i class="icon fa fa-shopping-bag" aria-hidden="true"></i><?php echo $nrw[0]; ?></a>
              </li>
			</ul>
			<?php } ?>              
          </nav>
          <!-- /.megamenu-horizontal --> 
</div>