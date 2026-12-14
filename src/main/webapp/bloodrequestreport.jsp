<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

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
				<h1 align="center">Blood Request Reports</h1>



				From :<input type="date" name="from" id="from"> To :<input
					type="date" name="to" id="to"> <input type="button"
					name="search" id="search" value="Search" class="btn btn-success">
				<!--  Enter Word :<input  type="text" name="text" id="text" > <input  type="button" name="search1" id="search1"  value ="Search1"class="btn btn-success" > -->
				<input type="button" name="all" id="all" value="All"
					onclick="location.href='bloodrequestreport.jsp';"
					class="btn btn-success">
				<div id="attach">
					<table class="table table-striped">
						<tr>

							<!-- uid, cust_name, email_id, mob, address, city, pin, country, password, oid, userid, grandtotal, status -->
							<th>Sr.No.</th>
							<th>Patient Name</th>
							<th>DOB</th>
							<th>Contact No.</th>
							<th>Blood Group</th>
							<th>Date Of Need</th>
							<th>Quantity</th>
							<th>Hospital Name</th>
							<th>Hospital Contact</th>
							<th>Entry Date</th>
						</tr>
						<%
							Class.forName("com.mysql.jdbc.Driver");
							Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");
							PreparedStatement ps = con.prepareStatement("select * from bloodrequest where bloodbank=? AND status='Delivered' ");
							ps.setString(1, session.getAttribute("bloodbankname").toString());
							ResultSet rs = ps.executeQuery();
							int count = 1;
							while (rs.next()) {
						%>
						<tr>
							<td><%=count%></td>
							<td><%=rs.getString(2)%></td>
							<td><%=rs.getString(3)%></td>
							<td><%=rs.getString(5)%></td>
							<td><%=rs.getString(7)%></td>
							<td><%=rs.getString(8)%></td>
							<td><%=rs.getString(9)%></td>
							<td><%=rs.getString(10)%></td>
							<td><%=rs.getString(11)%></td>
							<td><%=rs.getString(13)%></td>
						</tr>
						<%
							count++;
							}
						%>

					</table>
				</div>
				<br> <br>
				<br>
				<br>
				<br>
				<br>
				<br>

			</div>
		</div>
		<div class="row">
			<jsp:include page="bloodbank_footer.jsp"></jsp:include>
		</div>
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

		$("#search").click(function() {
			var from = $("#from").val();
			var to = $("#to").val();
			$.ajax({
				url : 'bloodrequestgetreport.jsp',
				data : 'from=' + from + '&to=' + to,
				method : 'post',
				success : function(result) {
					$("#attach").html(result);
				}
			});

		});
		$("#text").keyup(function() {
			var text = $("#text").val();
			//alert(text);
			$.ajax({
				url : 'bloodrequestgetreport.jsp',
				data : 'text=' + text,
				method : 'post',
				success : function(result) {
					$("#attach").html(result);
				}
			});

		});
	</script>
</body>
</html>