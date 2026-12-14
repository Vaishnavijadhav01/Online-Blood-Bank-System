<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.sql.*"%>
<%
	Class.forName("com.mysql.jdbc.Driver");
	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Blood Bank System</title>
</head>
<body>
	<div class="container-flued">
		<jsp:include page="bloodbank_header.jsp"></jsp:include>
		<div class="row">
			<div class="col-sm-10 col-md-10 col-xl-10"
				style="background-color: lightgray; margin-left: 232px; margin-top: -699px;">

				<div class="col-sm-3 col-md-3 col-xl-3"></div>
				<div class="col-sm-6 col-md-6 col-xl-6">
					<h2 align="center">
						<b>*Stock Update*</b>
					</h2>
					<%
						PreparedStatement ps = con.prepareStatement("Select * from stock where bname=?");

						ps.setString(1, session.getAttribute("bloodbankname").toString());
						ResultSet rs = ps.executeQuery();
						while (rs.next()) {
					%>
					<form action="updatebbstockdb.jsp" method="get">
						<div
							style="border: 3px solid gray; padding: 20px; padding-left: 10%; padding-right: 10%; padding-bottom: 20px;">
							<div class="form-group">
								<span class="glyphicon glyphicon-pencil">Blood Bank Name:</span>
								<input type="text" required value="<%=rs.getString(1)%>"
									name="bname" readonly class="form-control"
									class="glyphicon glyphicon-pencil">
							</div>



							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">A Positive:</span> <input
										type="number" required value="<%=rs.getString(2)%>"
										name="A_pos" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="aposoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="A_posqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>


							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">A Negative</span> <input
										type="number" required value="<%=rs.getString(3)%>"
										name="A_neg" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="anegoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="A_negqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>


							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">B Positive:</span> <input
										type="number" required value="<%=rs.getString(4)%>"
										name="B_pos" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="bposoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="B_posqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>


							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">B Negative</span> <input
										type="number" required value="<%=rs.getString(5)%>"
										name="B_neg" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="bnegoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="B_negqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>


							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">AB Positive:</span> <input
										type="number" required value="<%=rs.getString(6)%>"
										name="AB_pos" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="abposoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="AB_posqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>



							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">AB Negative</span> <input
										type="number" required value="<%=rs.getString(7)%>"
										name="AB_neg" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="abnegoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="AB_negqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>


							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">O Positive:</span> <input
										type="number" required value="<%=rs.getString(8)%>"
										name="O_pos" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="oposoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="O_posqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>



							<div class="row">
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">O Negative</span> <input
										type="number" required value="<%=rs.getString(9)%>"
										name="O_neg" readonly class="form-control">
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Operation</span>
									<!-- <input  type="number" style="display: none;"required  value="0"name="A_posadd"  class="form-control"  >  -->
									<select name="onegoperation" class="form-control">
										<option>Add</option>
										<option>Remove</option>
									</select>
								</div>
								<div class="col-sm-4 col-md-4 col-lg-4">
									<span class="glyphicon glyphicon-pencil">Qty</span> <input
										type="number" required value="0" name="O_negqty"
										class="form-control" class="glyphicon glyphicon-pencil">

								</div>
							</div>


							<br>
							<br>
							<br>



							<div class="form-group">

								<input type="submit" style="width: 30%; margin-left: 35%"
									name="Add Blood Bank" value="Update"
									class="form-control btn btn-success"
									class="glyphicon glyphicon-pencil">

							</div>
						</div>
					</form>
					<%
						}
					%>
				</div>
			</div>
			<br />
		</div>











		<div class="row">
			<jsp:include page="bloodbank_footer.jsp"></jsp:include>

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