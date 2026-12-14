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




	<jsp:include page="Header.jsp"></jsp:include>
	<!--./ HEADER SECTION BAR END -->


	<!--./ MAIN HEADER SECTION END -->


	<section id="contact">
		<div class="container">


			<div class="row text-center"
				data-scroll-reveal="enter from the bottom after .5s">
				<div
					class="col-lg-8 col-lg-offset-2 col-md-8 col-md-offset-2 col-sm-8 col-sm-offset-2">
					<h2>CONTACT US</h2>
					<p>For any blood donation camp arrangement as well as
						complaints or queries cantact us..!!</p>
					<br />
				</div>

			</div>
			<div class="row ">
				<div class="col-lg-6  col-md-6  col-sm-6 cont-div">
					<form action="contactus.jsp" method="get">
						<div class="form-group"
							data-scroll-reveal="enter from the left after .6s">
							<input type="text" name="name" id="name" class="form-control"
								required="required" placeholder="Your Name">
						</div>
						<div class="form-group"
							data-scroll-reveal="enter from the left after .7s">
							<input name="email" id="email" type="email" class="form-control"
								required="required" placeholder="Your Email">
						</div>
						<div class="form-group"
							data-scroll-reveal="enter from the left after .8s">
							<textarea name="message" id="message" required="required"
								class="form-control" style="min-height: 100px;"
								placeholder="Message"></textarea>
						</div>
						<div class="form-group"
							data-scroll-reveal="enter from the left after .9s">
							<button style="width: 100px" type="submit"
								class="btn btn-style-2 ">Send</button>
						</div>

					</form>
				</div>
				<div
					class="col-lg-4 col-lg-offset-1  col-md-4  col-md-offset-1 col-sm-4 col-sm-offset-1"
					data-scroll-reveal="enter from the right after .8s">
					<h3>
						<strong>OUR LOCATION </strong>
					</h3>
					<p>For more information of campaign..!!</p>

					<p>
						<strong>ADDRESS :</strong> Women's Polytechnic College,LATUR-413521
					</p>
					<br />



				</div>

			</div>
		</div>
	</section>
	<!--./ Contact End -->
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
