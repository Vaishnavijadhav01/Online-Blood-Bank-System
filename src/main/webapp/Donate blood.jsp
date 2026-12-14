<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
<title>Online Blood Bank System</title>
</head>
<body>
	<div class="container-flued">
		<jsp:include page="user_header.jsp"></jsp:include>
		<div class="row">
			<div class="col-sm-10 col-md-10 col-xl-10"
				style="background-color: lightgray; margin-left: 232px; margin-top: -699px;">

				<div class="col-sm-3 col-md-3 col-xl-3"></div>
				<div class="col-sm-6 col-md-6 col-xl-6">
					<h2 align="center">
						<b>*Donate Blood*</b>
					</h2>
					<form action="donateblood.jsp" method="get">
						<div
							style="border: 3px solid gray; padding: 20px; padding-left: 10%; padding-right: 10%; padding-bottom: 20px;">
							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Donor Name:</span> <input
									type="text" id="name" name="name" class="form-control"
									placeholder="Enter Your Name"
									class="glyphicon glyphicon-pencil">
							</div>

							<br>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Date of Birth:</span><br />
								<input name="dateofbirth" type="date" id="dateofbirth"
									class="form-control" maxlength="20" />
							</div>

							<br>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Gender:</span><br /> <select
									name="gender" id="gender" class="form-control">
									<option value="">Select</option>
									<option value="Male">Male</option>
									<option value="Female">Female</option>
								</select>
							</div>

							<br> <span class="glyphicon glyphicon-pencil">Frequency:</span><br />
							<SELECT name="frequency" onchange="frequncyhide()" id="frequency"
								class="form-control">
								<!--     onchange="ChangeDropdowns(this.value); -->

								<OPTION value="regular_donor">Regular donor</OPTION>
								<OPTION value="on_need_basis">On need basis</OPTION>
								<OPTION value="yet_to_donate">Yet to donate</OPTION>
							</SELECT>

							<script>
								function frequncyhide() {
									if (document.getElementById("frequency").value == "yet_to_donate") {
										$("#lastdonationrow").hide();
									}
								}
							</script>

							<br>

							<div class="form-group" id="lastdonationrow">
								<span class="glyphicon glyphicon-pencil">Last Donation
									Date:</span><br /> <input type="date" name="lastdonation" value=""
									id="lastdonation" class="form-control"
									style="width: 205px; height: 30px" />
							</div>

							<br>


							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Blood Group:</span><br />
								<SELECT name="bloodgroup" id="bloodgroup" class="form-control">
									<OPTION value="" selected="selected">Select</OPTION>
									<OPTION value="A+">A+</OPTION>
									<OPTION value="A-">A-</OPTION>
									<OPTION value="B+">B+</OPTION>
									<OPTION value="B-">B-</OPTION>
									<OPTION value="AB+">AB+</OPTION>
									<OPTION value="AB-">AB-</OPTION>
									<OPTION value="O+">O+</OPTION>
									<OPTION value="O-">O-</OPTION>
								</SELECT>

							</div>

							<br>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Contact No.:</span> <input
									type="text" id="contactno" name="contactno"
									class="form-control" placeholder="Enter Mobile No"
									class="glyphicon glyphicon-pencil">
							</div>

							<br>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Address:</span>
								<textarea name="address" id="address" cols="5" rows="2"
									class="form-control"
									placeholder="Enter Blood Bank Address Here..."
									class="glyphicon glyphicon-pencil"> 
</textarea>
							</div>

							<br>

							<div class="form-group">

								<input type="submit" class="form-control btn btn-success"
									name="Donate" value="Donate"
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