<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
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
						<b>*Request For Blood*</b>
					</h2>
					<form action="bloodrequest.jsp" method="get">
						<div
							style="border: 3px solid gray; padding: 20px; padding-left: 10%; padding-right: 10%; padding-bottom: 20px;">
							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Patient Name:</span> <input
									type="text" id="name" name="name" class="form-control"
									placeholder="Enter Patient Name"
									class="glyphicon glyphicon-pencil">
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Date of Birth:</span><br />
								<input name="dateofbirth" type="date" class="form-control"
									id="dateofbirth" value="" maxlength="20" style="" />
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Gender:</span><br /> <select
									name="gender" id="gender" class="form-control">
									<option value="">Select</option>
									<option value="Male">Male</option>
									<option value="Female">Female</option>
								</select>
							</div>



							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Contact No.:</span> <input
									type="text" id="donorcontactno" name="donorcontactno"
									class="form-control" placeholder="Enter Mobile No"
									class="glyphicon glyphicon-pencil">
							</div>


							<%
								Class.forName("com.mysql.jdbc.Driver");
								Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");
								PreparedStatement ps = con.prepareStatement("select bname from stock");
								ResultSet rs = ps.executeQuery();
							%>
							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Select Blood
									Bank</span><br /> <select name="bbank" class="text"
									onchange="getdata(event)" id="bbank" class="form-control"
									style="width: 400px; height: 30px;">
									<%
										while (rs.next()) {
									%>
									<option><%=rs.getString(1)%></option>
									<%
										}
									%>
								</select>
							</div>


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


							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">When Blood
									Needs:</span><br /> <input name="dateofneed" type="date"
									class="form-control" id="dateofneed" value="" maxlength="20">
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Quantity:</span> <input
									type="text" id="quantity" name="quantity" class="form-control"
									placeholder="Enter required blood quantity in bags"
									class="glyphicon glyphicon-pencil">
							</div>


							<hr width="400px">

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Hospital Name:</span> <input
									type="text" id="hname" name="hname" class="form-control"
									placeholder="Enter Hospital Name"
									class="glyphicon glyphicon-pencil">
							</div>

							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Hospital Contact
									No.:</span> <input type="text" id="contactno" name="contactno"
									class="form-control" placeholder="Enter Mobile No"
									class="glyphicon glyphicon-pencil">
							</div>




							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Address:</span>
								<textarea name="address" id="address" cols="5" rows="2"
									class="form-control"
									placeholder="Enter Blood Bank Address Here..."
									class="glyphicon glyphicon-pencil"> 
</textarea>
							</div>







							<div class="form-group">

								<input type="submit" style="width: 30%; margin-left: 35%"
									name="Submit Request" value="Submit Request"
									class="form-control btn btn-success"
									class="glyphicon glyphicon-pencil">

							</div>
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

			function getdata() {

				var bname = document.getElementById("bbank").value;
				//alert(bname);
				$.ajax({
					url : 'viewbloodstockdb.jsp',
					data : 'bname=' + bname,
					method : 'post',
					success : function(result) {
						//alert(result);

						document.getElementById("ss").innerHTML = result;
					}
				});
			}

		});
	</script>

</body>
</html>