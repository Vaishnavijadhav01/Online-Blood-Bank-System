<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Blood Bank System</title>
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
<style type="text/css">
a, h4 {
	color: white;
	font-weight: bold;
}

a:hover {
	color: red;
	font-weight: bold;
	font-size: 15px;
}
</style>

</head>
<body style="background-color: lightgray;">


	<div class="row">
		<div class="col-sm-12 col-md-12 col-xl-12"
			style="background-color: purple; color: white; height: 60px;">
			<h3 style="font-family: arial; font-weight: bold;">
				Online Blood Bank System<span
					class="glyphicon glyphicon-user "
					style="font-weight: bold; font-size: 22px; float: right"> <%
 	if (session.getAttribute("admin") == null) {
 		response.sendRedirect("Login.jsp");

 	} else {
 		out.print("Admin");

 	}
 %>

				</span>
			</h3>

		</div>
	</div>

	<div class="row">

		<div class="col-sm-2 col-md-2 col-xl-2"
			style="background-color: gray; color: white; height: 700px;">
			<div class="col-sm-12 col-md-12 col-xl-12">
				<h4>
					<span class="glyphicon glyphicon-cd"> </span> Admin Panel
				</h4>
				<div class="dropdown">


					<a href="Add Blood Bank.jsp" id="menutoggle1"><span
						class="glyphicon glyphicon-hand-right"> </span> Add Blood Bank </a> <br />
					<a href="View Blood Banks.jsp" id="menutoggle2"> <span
						class="glyphicon glyphicon-hand-right"> </span> View Blood Banks
					</a> <br> <a href="User Details.jsp"><span
						class="glyphicon glyphicon-hand-right"> </span> View Users Details</a>
					<br> <a href="View Blood Stock.jsp"><span
						class="glyphicon glyphicon-hand-right"></span> View Blood Stock</a> <br>
					<a href="Visitor Contacts.jsp" id="menutoggle1"><span
						class="glyphicon glyphicon-hand-right"> </span> Visitor Contacts </a><br>
					<a href="viewbloodstockreport.jsp"><span
						class="glyphicon glyphicon-hand-right"></span> Reports</a> <br> <a
						href="Logout.jsp"><span class="glyphicon glyphicon-hand-right"></span>
						Logout</a> <br>
				</div>

			</div>

		</div>
	</div>
</body>
</html>