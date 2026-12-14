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

	<section id="contact">
		<div class="container">


			<div class="row text-center"
				data-scroll-reveal="enter from the bottom after .5s">
				<div
					class="col-lg-8 col-lg-offset-2 col-md-8 col-md-offset-2 col-sm-8 col-sm-offset-2">
					<h2>Forget Password</h2>
					<p>* Note :Please Select the Account Type Then Enter Registered Email.</p>
					<br />
				</div>

			</div>
			<FIELDSET
				style="border-color: #CCCCCC; border-style: solid; border-width: 3px; border-radius: 3px; padding: 10px;">

				<div class="row ">
					<div class="col-lg-4  col-md-4  col-sm-4 cont-div"></div>
					<div class="col-lg-6  col-md-6  col-sm-6 cont-div">
						<form action="sendpass" method="get">
							<div class="input-group">
								<span class="input-group-btn"> <label
									class="btn  btn-primary " style="width: 100%; cursor: default;">Account
										&nbsp;&nbsp;</label>
								</span> <select class="form-control " name="acctype"
									style="width: 50%;">
									<option value="bb">Blood Bank</option>
									<option value="user">User</option>
								</select>
							</div>
							<br>

							<div class="input-group">
								<span class="input-group-btn">
									<button class="btn  btn-primary "
										style="width: 100%; cursor: default;" type="button">&nbsp;Email   </button>
								</span> <input type="text" class="form-control " name="email"
									placeholder="Enter Your Email" required style="width: 50%;">

							</div>
							<br>&nbsp;
							<div class="input-group">
								&nbsp;&nbsp; <span class="input-group-btn"> <!-- 				<input id="gobutton" name="send" type="submit" value="Continue" class="Bluebuttonstyle" > -->
									<input type="submit" class="btn  btn-primary "
									style="width: 130%; border-radius: 5px;"
									value="Submit &nbsp;&nbsp;">
								</span> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br />

							</div>
						</form>
					</div>

				</div>

			</fieldset>

		</div>
	</section>


	<!--./ MAIN HEADER SECTION END -->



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
