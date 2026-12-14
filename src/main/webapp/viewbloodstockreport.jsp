<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Blood Bank System</title>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
</head>
<body>
	<div class="container-flued">
		<%
			if (session.getAttribute("admin") != null) {
		%>
		<jsp:include page="admin_header.jsp"></jsp:include>

		<%
			}
		%>
		<%
			if (session.getAttribute("bloodbank") != null) {
		%>
		<jsp:include page="bloodbank_header.jsp"></jsp:include>

		<%
			}
		%>


		<div
			style="background-color: lightgray; margin-left: 234px; margin-top: -699px;">
			<h2 align="center">
				<b>*Blood Stock Report*</b>
			</h2>
			<div class="row">
				<div class="col-sm-12 col-md-3 col-xl-3">
					<%
						Class.forName("com.mysql.jdbc.Driver");
						Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");
						PreparedStatement ps = con.prepareStatement("select bname from stock");
						ResultSet rs = ps.executeQuery();
					%>
					<span class="glyphicon glyphicon-pencil">Select Blood Bank</span><br />
					<select name="bbank" onchange="getdata(event)" id="bbank"
						class="form-control">
						<%
							while (rs.next()) {
						%>
						<option><%=rs.getString(1)%></option>
						<%
							}
						%>
					</select>
				</div>

				<div class="col-sm-12 col-md-3 col-xl-3">
					<span class="glyphicon glyphicon-pencil">From</span><br /> <input
						type="date" id="from" class="form-control">

				</div>

				<div class="col-sm-12 col-md-3 col-xl-3">
					<span class="glyphicon glyphicon-pencil">To</span><br /> <input
						type="date" id="to" class="form-control">

				</div>

				<div class="col-sm-12 col-md-3 col-xl-3">
					<span class=""></span><br /> <input type="button" id=""
						onclick="getdata()" class="btn btn-success" value="Show">

				</div>

			</div>

			<div class="col-sm-12 col-md-12 col-xl-12" id="ss"
				style="maring-top: -500px;"></div>

			<br>



		</div>
	</div>

	<br />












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
		function getdata() {

			var bname = document.getElementById("bbank").value;
			var from = document.getElementById("from").value;
			var to = document.getElementById("to").value;
			//alert(bname);
			$.ajax({
				url : 'viewbloodstockgetreport.jsp',
				data : 'bname=' + bname + '&from=' + from + '&to=' + to,
				method : 'post',
				success : function(result) {
					//alert(result);

					document.getElementById("ss").innerHTML = result;
				}
			});
		}
	</script>
	<script
		src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

</body>
</html>