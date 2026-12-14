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
	<script type="text/javascript">
		$(document).ready(function() {
			//$("#listmenu1").hide();
			//$("#menutoggle1").click(function(){
			$("#listmenu1").slideToggle();
		});
);
	</script>
	<div class="row">
		<div class="col-sm-12 col-md-12 col-xl-12"
			style="background-color: purple; color: white; height: 60px;">
			<h3 style="font-family: arial; font-weight: bold;">
				Secured Integration of Online Blood Bank<span
					class="glyphicon glyphicon-user "
					style="font-weight: bold; font-size: 22px; float: right"> <%
 	if (session.getAttribute("bloodbankname") != null) {
 		out.print(session.getAttribute("bloodbankname"));
 	} else if (session.getAttribute("admin") != null) {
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
					<span class="glyphicon glyphicon-th-list"> </span> Menu
				</h4>
				<div class="dropdown">

					<a href="User Details.jsp" id=""><span
						class="glyphicon glyphicon-hand-right"> </span> View User Details
					</a> <br /> <a href="View Blood Requests.jsp" id=""><span
						class="glyphicon glyphicon-hand-right"> </span> View Blood
						Requests </a> <br /> <a href="View Donors.jsp" id=""><span
						class="glyphicon glyphicon-hand-right"> </span> View Donors </a> <br />

					<a href="stockupdate.jsp" id=""> <span
						class="glyphicon glyphicon-hand-right"> </span> Blood Stock Update
					</a> <br> <a href="View Blood Stock.jsp"><span
						class="glyphicon glyphicon-hand-right"> </span> View Blood Stock</a> <br>
					

					<a href="View Camp Requests.jsp"><span
						class="glyphicon glyphicon-hand-right"></span> View Camp Requests</a>
					<br> <a id="menutoggle1"><span
						class="glyphicon glyphicon-hand-right"> </span> Reports <aa  class="caret"></aa></a>
					<ul style="list-style-type: none;" id="listmenu1">

						<li><a href="bloodrequestreport.jsp"
							class="glyphicon glyphicon-list-alt"><b>Request Report</b></a></li>
						<li><a href="donatebloodreport.jsp"
							class="glyphicon glyphicon-list-alt"><b>Donor Report</b></a></li>
						<li><a href="#" class="glyphicon glyphicon-list-alt"><b>Stock Report</b></a></li>

					</ul>
					<br> <a href="Change Password.jsp"><span
						class="glyphicon glyphicon-hand-right"></span> Change Password</a> <br>
					<a href="Logout.jsp"><span
						class="glyphicon glyphicon-hand-right"></span> Logout</a> <br>
				</div>

			</div>

		</div>
	</div>


</body>
</html>