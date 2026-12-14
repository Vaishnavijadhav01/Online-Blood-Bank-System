<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Blood Bank System</title>
</head>
<body>

	<%
		if (session.getAttribute("admin") == null) {
			response.sendRedirect("Login.jsp");

		}
	%>

	<div class="container-flued">
		<jsp:include page="admin_header.jsp"></jsp:include>
		<div class="row">
			<div class="col-sm-10 col-md-10 col-xl-10"
				style="background-color: lightgray; margin-left: 232px; margin-top: -699px;">

				<div class="col-sm-3 col-md-3 col-xl-3"></div>
				<div class="col-sm-6 col-md-6 col-xl-6">
					<h2 align="center">
						<b>*Blood Bank Registration*</b>
					</h2>
					<form action="registerbb.jsp" method="get">
						<div
							style="border: 3px solid gray; padding: 20px; padding-left: 10%; padding-right: 10%; padding-bottom: 20px;">
							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Blood Bank Name:</span>
								<input type="text" required name="name" class="form-control"
									placeholder="Enter Blood Bank Name"
									class="glyphicon glyphicon-pencil">
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Registration No:</span>
								<input type="text" name="registrationno" class="form-control"
									placeholder="Enter Registration No"
									class="glyphicon glyphicon-pencil">
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Email:</span> <input
									type="email" name="email" class="form-control"
									placeholder="Enter Email" class="glyphicon glyphicon-pencil">
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Contact No.:</span> <input
									type="text" name="contactno" class="form-control"
									placeholder="Enter Mobile No"
									class="glyphicon glyphicon-pencil">
							</div>




							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Address:</span>
								<textarea name="address" cols="5" rows="3" class="form-control"
									placeholder="Enter Blood Bank Address Here..."
									class="glyphicon glyphicon-pencil"> 
</textarea>
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Username:</span> <input
									type="text" name="username" class="form-control"
									placeholder="Provide Username"
									class="glyphicon glyphicon-pencil">
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Password:</span> <input
									type="password" name="password" class="form-control"
									placeholder="Provide Password"
									class="glyphicon glyphicon-pencil">
							</div>





							<br>
							<div class="form-group">

								<input type="submit" style="width: 30%; margin-left: 35%"
									name="Add Blood Bank" value="Add Blood Bank"
									class="form-control btn btn-success"
									class="glyphicon glyphicon-pencil">

							</div>
						</div>
					</form>
				</div>
			</div>
			<br />
		</div>











		<div class="row">
			<jsp:include page="admin_footer.jsp"></jsp:include>

		</div>

		<script type="text/javascript">
			$(document).ready(function() {
				$("#listmenu1").hide();
				$("#menutoggle1").click(function() {
					$("#listmenu1").slideToggle();
				});

				$("#listmenu2").hide();
				$("#menutoggle2").click(function() {
					$("#listmenu2").slideToggle();
				});

			});
		</script>
	</div>
</body>
</html>