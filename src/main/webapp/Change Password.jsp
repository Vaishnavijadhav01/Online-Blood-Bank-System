<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Blood Bank System</title>
</head>
<body>
	<div class="container-flued">
		<%
			if (session.getAttribute("bloodbank") != null) {
		%>
		<jsp:include page="bloodbank_header.jsp"></jsp:include>
		<%
			}
		%>

		<%
			if (session.getAttribute("user") != null) {
		%>
		<jsp:include page="user_header.jsp"></jsp:include>
		<%
			}
		%>
		<div class="row">
			<div class="col-sm-10 col-md-10 col-xl-10"
				style="background-color: lightgray; margin-left: 232px; margin-top: -699px;">

				<div class="col-sm-3 col-md-3 col-xl-3"></div>
				<div class="col-sm-6 col-md-6 col-xl-6">
					<h2 align="center">
						<b>*Change Password*</b>
					</h2>
					<form onsubmit="return check()" action="changepassword.jsp"
						method="get">
						<div
							style="border: 3px solid gray; padding: 20px; padding-left: 10%; padding-right: 10%; padding-bottom: 20px;">
							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Old Password :</span> <input
									type="password" id="oldpass" name="oldpass"
									class="form-control" placeholder="Enter Old Password"
									class="glyphicon glyphicon-pencil">
							</div>

							<br>
							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">New Password :</span> <input
									type="password" id="newpass" name="newpass"
									class="form-control" placeholder="Enter New Password"
									class="glyphicon glyphicon-pencil">
							</div>

							<br>


							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Confirm New
									Password :</span> <input type="password" id="conpass" name="conpass"
									class="form-control" placeholder="Confirm New Password"
									class="glyphicon glyphicon-pencil">
							</div>

							<br>



							<div class="form-group">

								<input type="submit" style="width: 40%; margin-left: 29%"
									name="changepass" value="Change Password"
									class="form-control btn btn-success"
									class="glyphicon glyphicon-pencil">

							</div>

							<br>

						</div>
					</form>
				</div>
			</div>
		</div>
		<br />
	</div>











	<div class="row">
		<jsp:include page="user_footer.jsp"></jsp:include>

	</div>

	<script type="text/javascript">
		function check() {
			var newpass = document.getElementById("newpass").value;
			var conpass = document.getElementById("conpass").value;

			if (newpass == conpass) {
				return true;
			} else {
				alert("Please Check Password");

				return false;
			}
		}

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

</body>
</html>