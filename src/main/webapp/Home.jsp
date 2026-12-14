<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8" />
<meta name="viewport"
	content="width=device-width, initial-scale=1, maximum-scale=1" />
<meta name="description" content="" />
<meta name="author" content="" />
<!--[if IE]>
        <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
        <![endif]-->
<title>Online Blood Bank System</title>
<link rel="icon" type="image/x-icon" href="assets/img/logo.jfif">
<!--  Bootstrap Style -->
<link href="assets/css/bootstrap.css" rel="stylesheet" />
<!--  Font-Awesome Style -->
<link href="assets/css/font-awesome.min.css" rel="stylesheet" />
<!--  Pretty Photo Style -->
<link href="assets/css/prettyPhoto.css" rel="stylesheet" />
<!--  Google Font Style -->
<link href='http://fonts.googleapis.com/css?family=Open+Sans'
	rel='stylesheet' type='text/css' />
<link href='http://fonts.googleapis.com/css?family=Nova+Flat'
	rel='stylesheet' type='text/css' />
<!--  Custom Style -->
<link href="assets/css/style.css" rel="stylesheet" />
<!-- HTML5 shim and Respond.js IE8 support of HTML5 elements and media queries -->
<!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
      <script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
    <![endif]-->
</head>
<body>
	<div id="pre-div">
		<div id="loader"></div>
	</div>
	<!--/. End Preloader -->

	<jsp:include page="Header.jsp"></jsp:include>
	<!--./ HEADER SECTION BAR END -->
	<div id="main-head">

		<div class="container">
			<div class="row">
				<div class="col-lg-3  col-md-3 col-sm-12">


					<h2>ARRANGE DONATION CAMP</h2>

					<span><strong><i class=""></i>3000 donors connected
							till now..!! </strong></span><br> <span><strong><i class=""></i>Arrange
							blood donation camp </strong></span>
					<form action="campreq.jsp" method="get">
						<div class="form-group">
							<input type="text" name="email" class="form-control" id="email"
								required="required" placeholder="Your Email">
						</div>
						<div class="form-group">
							<input type="text" name="mobile" class="form-control" id="mobile"
								required="required" placeholder="Mobile number">
						</div>

						<div class="form-group">
							<button type="submit" class="btn btn-style-1 btn-lg ">DONATE
								NOW</button>
						</div>

					</form>


				</div>
				<div class="col-lg-9 col-md-9 col-sm-12">
					<div id="carousel-slider" class="carousel slide"
						data-ride="carousel">

						<div class="carousel-inner">
							<div class="item active">

								<img src="assets/img/slider/1.jpg" width="1024px" height="300px"
									alt="">
							</div>
							<div class="item">
								<img src="assets/img/slider/2.jpg" width="1024px" height="300px"
									alt="">
							</div>
							<div class="item">
								<img src="assets/img/slider/3.jpg" width="1024px" height="300px"
									alt="">
							</div>
						</div>
						<!--INDICATORS-->
						<ol class="carousel-indicators">
							<li data-target="#carousel-slider" data-slide-to="0"
								class="active"></li>
							<li data-target="#carousel-slider" data-slide-to="1"></li>
							<li data-target="#carousel-slider" data-slide-to="2"></li>
						</ol>
						<!--PREVIUS-NEXT BUTTONS-->
						<a class="left carousel-control" href="#carousel-example"
							data-slide="prev"> <i
							class="fa fa-angle-left fa-2x control-icon main-color"></i>
						</a> <a class="right carousel-control" href="#carousel-example"
							data-slide="next"> <i
							class="fa fa-angle-right fa-2x control-icon main-color"></i>
						</a>
					</div>
				</div>
			</div>

		</div>
	</div>
	<!--./ MAIN HEADER SECTION END -->
	<div id="budget">
		<div class="container">
			<div class="row text-center"
				data-scroll-reveal="enter from the bottom after .3s">
				<div
					class="col-lg-8 col-lg-offset-2 col-md-8 col-md-offset-2 col-sm-8 col-sm-offset-2">
					<h2>OUR CONCEPT OF WORKING</h2>
					<p>"The main objective of the Secured Integration of Online
						Blood Bank System is to provide information about the blood banks,
						the type of blood is available to the needy, and how much quantity
						is there in every blood bank will be maintained accordingly".</p>
					<br />
				</div>
			</div>
			<div class="row" data-scroll-reveal="enter from the top after .6s">

			</div>
		</div>
	</div>
	<!--./ BUDGET SECTION END -->
	<div class="reviews-section">

		<div class="container">
			<div class="row ">
				<div class="col-lg-12 col-md-12 ">
					<h2>DONOR REVIEWS</h2>
					<div id="reviews" class="carousel slide" data-ride="carousel">

						<ol class="carousel-indicators">
							<li data-target="#reviews" data-slide-to="0" class=""></li>
							<li data-target="#reviews" data-slide-to="1" class=""></li>
							<li data-target="#reviews" data-slide-to="2" class="active"></li>
						</ol>

						<div class="carousel-inner">
							<div class="item">
								<div class="container center">
									<div
										class="col-lg-6 col-lg-offset-3 col-md-6 col-md-offset-3 slide-custom">

										<h4>
											<i class="fa fa-quote-left"></i>Bring a life back to power.
											Make blood donation your responsibility.<i
												class="fa fa-quote-right"></i>
										</h4>

										<h5 class="pull-right">
											<strong class="c-black">-Abhay Panchal (Nilanga)</strong>
										</h5>
									</div>
								</div>
							</div>
							<div class="item">
								<div class="container center">
									<div
										class="col-lg-6 col-lg-offset-3 col-md-6 col-md-offset-3 slide-custom">
										<h4>
											<i class="fa fa-quote-left"></i>A single pint can save three
											lives, a single gesture can create a million smiles. <i
												class="fa fa-quote-right"></i>
										</h4>

										<h5 class="pull-right">
											<strong class="c-black">-Amol Hangarge (Latur)</strong>
										</h5>
									</div>
								</div>
							</div>
							<div class="item active">
								<div class="container center">
									<div
										class="col-lg-6 col-lg-offset-3 col-md-6 col-md-offset-3 slide-custom">
										<h4>
											<i class="fa fa-quote-left"></i>Donating blood is a very
											hepful concept and on special occasions there shouls be blood
											donation camp arrangements.<i class="fa fa-quote-right"></i>
										</h4>

										<h5 class="pull-right">
											<strong class="c-black">-Prakash Baheti (Latur)</strong>
										</h5>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

	</div>
	<!--./ REVIEWS SECTION END -->
	<div id="vedio-sec">
		<div class="container">
			<div class="row ">
				<div class="col-lg-6 col-md-6 col-sm-6 ">
					<h3>How We Work ? Checkout..</h3>

					<p data-scroll-reveal="enter from the left after 0.1s">
						Checkout the following procedure..</p>


					<ul>
						<li data-scroll-reveal="enter from the left after 0.5s">
							First of all donor camp will be arranged on various occasions to
							collect blood from donor.</li>

						<li data-scroll-reveal="enter from the left after 0.9s">
							Blood bank employee will check the donor's health and his/her
							blood group.</li>
						<li data-scroll-reveal="enter from the left after 1.3s">
							After donation all blood stock will be submitted to the
							particular blood bank who arranged the blood donation camp.</li>

						<li data-scroll-reveal="enter from the left after 1.9s">As
							per the patient need the blood he/she can check blood in blood
							bank and contact online to the blood bank.</li>

					</ul>



				</div>

			</div>

		</div>
	</div>
	<!--./ VEDIO SECTION END -->
	<div id="recent-events">
		<div class="container">
			<div class="row text-center"
				data-scroll-reveal="enter from the bottom after .5s">
				<div
					class="col-lg-8 col-lg-offset-2 col-md-8 col-md-offset-2 col-sm-8 col-sm-offset-2">
					<h2>RECENT EVENTS</h2>
					<p>Bood donation events at hospital and blood donation camp..</p>
				</div>
			</div>
			<div class="row pad-low "
				data-scroll-reveal="enter from the top after .7s">
				<div class="col-lg-3 col-md-3 col-sm-4 col-xs-12  ">
					<div class="recent-events-wrap">
						<img class="img-responsive" src="assets/img/portfolio/small/1.jfif"
							alt="">
						<div class="overlay">
							<div class="recent-events-inner">
								<h3>
									<a href="#">Women's Polytechnic College </a>
								</h3>
								<p></p>
								<a class="preview" href="assets/img/portfolio/big/1.jfif"><i
									class="fa fa-eye"></i>Event held on 15 Aug 2021</a>
							</div>
						</div>
					</div>
				</div>

				<div class="col-lg-3 col-md-3 col-sm-4 col-xs-12  ">
					<div class="recent-events-wrap">
						<img class="img-responsive" src="assets/img/portfolio/small/2.jfif"
							alt="">
						<div class="overlay">
							<div class="recent-events-inner">
								<h3>
									<a href="#">Women's Polytechnic College </a>
								</h3>
								<p></p>
								<a class="preview" href="assets/img/portfolio/big/2.jfif"><i
									class="fa fa-eye"></i>Event held on 15 Aug 2021</a>
							</div>
						</div>
					</div>
				</div>

				<div class="col-lg-3 col-md-3 col-sm-4 col-xs-12  ">
					<div class="recent-events-wrap">
						<img class="img-responsive" src="assets/img/portfolio/small/3.jfif">
						<div class="overlay">
							<div class="recent-events-inner">
								<h3>
									<a href="#">Women's Polytechnic College </a>
								</h3>
								<a class="preview" href="assets/img/portfolio/big/3.jfif"><i
									class="fa fa-eye"></i>View Event held 15 Aug 2021</a>
							</div>
						</div>
					</div>
				</div>

				<div class="col-lg-3 col-md-3 col-sm-4 col-xs-12  ">
					<div class="recent-events-wrap">
						<img class="img-responsive" src="assets/img/portfolio/small/1.jpg">
						<div class="overlay">
							<div class="recent-events-inner">
								<h3>
									<a href="#">Women's Polytechnic College </a>
								</h3>
								<a class="preview" href="assets/img/portfolio/big/1.jpg"><i
									class="fa fa-eye"></i>View Event held 15 Aug 2021</a>
							</div>
						</div>
					</div>
				</div>





			</div>
		</div>
	</div>
	<!--./ EVENT SECTION END -->

	<jsp:include page="Footer.jsp"></jsp:include>
	<!--./ footer-end End -->
	<div class="move-me">


		<a href="#home" class="scrollup"><i class="fa fa-chevron-up"></i></a>
	</div>
	<!--END SCROLLUP LINK SECTION-->

	<!--  Jquery Core Script -->
	<script src="assets/js/jquery-1.10.2.js"></script>
	<!--  Core Bootstrap Script -->
	<script src="assets/js/bootstrap.js"></script>
	<!--  Scrolling Script -->
	<script src="assets/js/jquery.easing.min.js"></script>
	<!--  PrettyPhoto Script -->
	<script src="assets/js/jquery.prettyPhoto.js"></script>
	<!--  knob Scripts -->
	<script src="assets/js/jquery.knob.js"></script>
	<!--  SCROLL REVEAL Scripts -->
	<script src="assets/js/scrollReveal.js"></script>
	<!--  Custom Scripts -->
	<script src="assets/js/custom.js"></script>
	<script>
		
	</script>
</body>
</html>
