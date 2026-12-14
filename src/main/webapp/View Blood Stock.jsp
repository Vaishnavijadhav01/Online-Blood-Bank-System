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
<body onload="getdata()">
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
						<b>*Blood Stock*</b>
					</h2>
					<form action="donateblood.jsp" method="get">
						<div
							style="border: 3px solid gray; padding: 20px; padding-left: 10%; padding-right: 10%; padding-bottom: 20px;">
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

							<div class="row" id="ss"></div>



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
	</script>
	<script
		src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

</body>
</html>