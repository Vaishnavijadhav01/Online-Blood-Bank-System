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

	<section id="contact">
		<div class="container">


			<div class="row text-center"
				data-scroll-reveal="enter from the bottom after .5s">
				<div
					class="col-lg-8 col-lg-offset-2 col-md-8 col-md-offset-2 col-sm-8 col-sm-offset-2">
					<h2>LOGIN</h2>
					<p>* Note :Please Select the Account Type Then Enter Username
						and Password.</p>
					<br />
				</div>

			</div>
			<FIELDSET
				style="border-color: #CCCCCC; border-style: solid; border-width: 3px; border-radius: 3px; padding: 10px;">

				<div class="row ">
					<div class="col-lg-4  col-md-4  col-sm-4 cont-div"></div>
					<div class="col-lg-6  col-md-6  col-sm-6 cont-div">
						<form action="logincheck.jsp" method="post">
							<div class="input-group">
								<span class="input-group-btn"> <label
									class="btn  btn-primary " style="width: 100%; cursor: default;">Account
										&nbsp;&nbsp;</label>
								</span> <select class="form-control " name="acctype"
									style="width: 50%;">
									<option value="admin">Admin</option>
									<option value="bb">Blood Bank</option>
									<option value="user">User</option>
								</select>
							</div>
							<br>

							<div class="input-group">
								<span class="input-group-btn">
									<button class="btn  btn-primary "
										style="width: 100%; cursor: default;" type="button">UserName</button>
								</span> <input type="text" class="form-control " name="username"
									placeholder="Enter your email" required style="width: 50%;">

							</div>
							<br>
							<div class="input-group">
								<span class="input-group-btn">
									<button class="btn  btn-primary "
										style="width: 99%; cursor: default;" type="button">Password
										&nbsp;</button>
								</span> <input type="password" class="form-control" name="password"
									autocomplete="off" placeholder="Enter your password" required
									style="width: 50%;">

							</div>
							<a href="Registration Form.jsp">New User? Register Here</a>
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<a href="Forget password.jsp">Forget Password?<br /></a>

							<div class="input-group">
								&nbsp;&nbsp; <span class="input-group-btn"> <!-- 				<input id="gobutton" name="send" type="submit" value="Continue" class="Bluebuttonstyle" > -->
									<input type="submit" class="btn  btn-primary "
									style="width: 130%; border-radius: 5px;"
									value="Login &nbsp;&nbsp;">
								</span> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <input
									type="reset" class="btn  btn-primary"
									style="width: 22%; margin-left: 10%;"
									value="Clear &nbsp;&nbsp;"> <br />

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
