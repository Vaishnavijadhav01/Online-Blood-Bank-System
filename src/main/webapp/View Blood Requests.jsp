<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<style>
table, th, td {
	border: 2px solid black;
}
</style>
<meta charset="UTF-8">
<title>Online Blood Bank System</title>
</head>
<body style="background-color: lightgrey;">
	<div class="container-flued">
		<jsp:include page="bloodbank_header.jsp"></jsp:include>
		<div class="row">
			<div class="col-sm-10 col-md-10 col-xl-10"
				style="background-color: lightgray; margin-left: 232px; margin-top: -699px;">
				<h1 align="center">
					<b>*Blood Requests*</b>
				</h1>
				<%
					Class.forName("com.mysql.jdbc.Driver");
					Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");

					PreparedStatement ps = con.prepareStatement("select * from bloodrequest where bloodbank=?  ");
					ps.setString(1, session.getAttribute("bloodbankname").toString());

					int count = 1;
				%>
				<table class="table">
					<tr bordercolor=black>
						<th>SR. NO.</th>
						<th>Patient Name</th>
						<th>Date Of Birth</th>
						<th>Gender</th>
						<th>Blood Bank</th>
						<th>Blood Group</th>
						<th>Blood Need On</th>
						<th>Quantity</th>
						<th>Hospital Name</th>
						<th>Hospital Contact</th>
						<th>Hospital Address</th>
						<th>Status</th>
						<th>Change Status</th>
					</tr>
					<%
						ResultSet rs = ps.executeQuery();
						while (rs.next()) {
					%>
					<tr>
						<td><%=count%></td>
						<td><%=rs.getString(2)%></td>
						<td><%=rs.getString(3)%></td>
						<td><%=rs.getString(4)%></td>
						<td><%=rs.getString(6)%></td>
						<td><%=rs.getString(7)%></td>
						<td><%=rs.getString(8)%></td>
						<td><%=rs.getString(9)%></td>
						<td><%=rs.getString(10)%></td>
						<td><%=rs.getString(11)%></td>
						<td><%=rs.getString(12)%></td>
						<td><% 
						
						
						if(rs.getString(14).equals("Undelivered")){
						out.print("<span style='color:red;'>"+rs.getString(14)+"</span>");
						}else{
							out.print("<span style='color:green;'>"+rs.getString(14)+"</span>");
							
						}
						%></td>
						<td><a class="btn btn-success" href="changerstatus.jsp?sr=<%=rs.getString(1)%>&status=<%=rs.getString(14)%>">Change</a></td>
					</tr>
					<%
						count++;
						}
					%>



				</table>
				<br> <br>
				<br>
				<br>
				<br>
				<br>
				<br>

			</div>
		</div>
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
</body>
</html>