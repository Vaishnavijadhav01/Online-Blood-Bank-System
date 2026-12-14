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
	<jsp:include page="Header.jsp"></jsp:include>
	<!--./ HEADER SECTION BAR END -->

	<div class="container">
		<div class="row sub_content">
			<div class="who">
				<div
					class="col-lg-20 col-lg-offset-3 col-md-20 col-md-offset-3 col-sm-20 col-sm-offset-3">

					<TABLE>

						<tr>
							<td width="100%"><br />
								<h2 align="center">
									<strong>User Registration Form </strong>
								</h2></TD>

						</TR>


						<TR>

							<TD><UL>
									<LI>We are very glad that you want to signup as donor.</LI>
									<LI>To register as a blood donor is a responsibility.</LI>
									<LI>Once you are a registered donor, implies that you will
										be glad or privileged to donate blood at all possible times.</LI>
									<li>We respect your privacy. We will never rent, sell or
										give away your email to any third party.</li>
								</UL></TD>
						</TR>

					</TABLE>
				</div>
			</div>
		</div>
	</div>
	<div class="clear"></div>
	<br />
	<div
		class="col-lg-15 col-lg-offset-1 col-md-15 col-md-offset-1 col-sm-15 col-sm-offset-1">
		<h3 style="color: black">General Information :</h3>
		<form action="registeruser.jsp" method="get">
			<FIELDSET
				style="border-color: #CCCCCC; border-style: solid; border-width: 3px; border-radius: 3px; padding: 10px;">


				<TABLE width="600" cellpadding="0" cellspacing="8">
					<TR>
						<TD width="40%"><DIV align="right">
								<DIV align="left">
									&nbsp;<SPAN class="redtext">*</SPAN> Full Name
								</DIV>
							</DIV></TD>
						<TD width="77%"><INPUT type="text" required name="name"
							value="" id="name" class="text" validate="required:true"
							style="width: 205px; height: 23px" /></TD>
					</TR>
					<TR>
						<TD><DIV align="right">
								<DIV align="left">
									&nbsp;<SPAN class="redtext">*</SPAN> Gender
								</DIV>
							</DIV></TD>
						<TD><select name="gender" class="text" id="gender"
							style="width: 205px" validate="required:true">
								<option value="">Select</option>
								<option value="Male">Male</option>
								<option value="Female">Female</option>
						</select></TD>
					</TR>

					<TR>
						<TD><div align="right">
								<div align="left">
									&nbsp;<span class="redtext">*</span> Date of Birth
								</div>
							</div></TD>
						<TD><input name="dateofbirth" type="date" class="text"
							id="dateofbirth" value="" maxlength="20"
							style="width: 205px; height: 30px" /></TD>
					</TR>

					<TR>
						<TD><DIV align="left">
								&nbsp;<SPAN class="redtext">*</SPAN> Blood Group
							</DIV></TD>
						<TD><SELECT name="bloodgroup" class="text" id="bloodgroup"
							style="width: 205px; height: 23px"
							title=" <img src=images/error_bang.gif> Required!" required>
								<OPTION value="" selected="selected">Select</OPTION>
								<OPTION value="A+">A+</OPTION>
								<OPTION value="A-">A-</OPTION>
								<OPTION value="B+">B+</OPTION>
								<OPTION value="B-">B-</OPTION>
								<OPTION value="AB+">AB+</OPTION>
								<OPTION value="AB-">AB-</OPTION>
								<OPTION value="O+">O+</OPTION>
								<OPTION value="O-">O-</OPTION>
						</SELECT></TD>
					</TR>



					<TR>
						<TD><DIV align="left">
								&nbsp;<SPAN class="redtext">*</SPAN> Email
							</DIV></TD>
						<TD><INPUT name="email" type="text" class="text" id="email"
							value="" maxlength="50" style="width: 205px; height: 23px" /></TD>
					</TR>

					<TR>
						<TD><DIV align="left">
								&nbsp;<SPAN class="redtext">*</SPAN> Mobile No
							</DIV></TD>
						<TD><INPUT name="mobile" type="text" class="text"
							maxlength="10" id="mobile" maxlength="50"
							title=" <img src=images/error_bang.gif> Required!"
							validate="required:true" style="width: 205px; height: 23px"
							onchange="copyTA(this.form);" />
					<TR>
						<TD><DIV align="left">&nbsp;&nbsp;&nbsp;Address</DIV></TD>
						<TD><TEXTAREA name="address" rows="3" wrap="physical"
								id="address" style="width: 205px" class="text"></TEXTAREA></TD>
					</TR>



					<TR>
						<TD width="40%"><DIV align="right">
								<DIV align="left">
									&nbsp;<SPAN class="redtext">*</SPAN> City
								</DIV>
							</DIV></TD>
						<TD width="77%"><INPUT type="text" name="city" value=""
							id="city" class="text" validate="required:true"
							style="width: 205px; height: 23px" /></TD>
					</TR>


					<TR>
						<TD width="23%"><div align="right">
								<div align="left">&nbsp;&nbsp;&nbsp;District</div>
							</div></TD>
						<TD width="77%"><input type="text" name="district"
							class="text" id="district" style="width: 205px; height: 23px" />
						</TD>
					</TR>
					<tr>
						<td><div align="left">
								&nbsp;<span class="redtext">*</span> Pin Code
							</div></td>
						<td><input name="zip" type="text" class="text" id="zip"
							value="" maxlength="50"
							title=" <img src=images/error_bang.gif> Required!"
							validate="required:true" style="width: 205px; height: 23px;" /></td>
					</tr>



					<input type="hidden" name="email_notify" id="email_notify"
						value="Yes" />



					<input type="hidden" name="msg_notify" id="msg_notify" value="Yes" />


				</TABLE>
				<BR />

				<TABLE width="600" cellpadding="0" cellspacing="8">




					<TR>
						<TD width="40%"><div align="right">
								<div align="left">
									&nbsp;<span class="redtext">*</span> Username
								</div>
							</div></TD>
						<TD width="77%"><input name="username" type="text"
							class="text" id="username" value="" maxlength="20"
							style="width: 205px; height: 23px" /></TD>
					</TR>
					<TR>
						<TD><DIV align="right">
								<DIV align="left">
									&nbsp;<SPAN class="redtext">*</SPAN> Password
								</DIV>
							</DIV></TD>
						<TD><INPUT name="password" type="password" class="text"
							id="password" value="" maxlength="20"
							style="width: 205px; height: 23px" /></TD>
					</TR>
					<TR>
						<TD><DIV align="right">
								<DIV align="left">
									&nbsp;<SPAN class="redtext">*</SPAN> Retype Password
								</DIV>
							</DIV></TD>
						<TD><INPUT name="confirm_password" type="password"
							class="text" id="confirm_password" value="" maxlength="20"
							style="width: 205px; height: 23px" /></TD>
					</TR>
				</TABLE>

			</FIELDSET>

			<TABLE width="450" cellspacing="0" cellpadding="0">
				<TR>
					<TD><DIV align="right">
							<input id="gobutton" name="send" type="submit" value="Continue"
								class="Bluebuttonstyle" /> &nbsp; <INPUT id="gobutton"
								name="Submit3" type="reset" class="Bluebuttonstyle"
								value="Reset" /> &nbsp;
						</DIV></TD>
				</TR>
			</TABLE>
		</FORM>
	</div>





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
