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
		<jsp:include page="admin_header.jsp"></jsp:include>
		<div class="row">
			<div class="col-sm-10 col-md-10 col-xl-10"
				style="background-color: lightgray; margin-left: 232px; margin-top: -699px;">
				<h1 align="center">
					<b>*Visitor Contacts*</b>
				</h1>
				<%
					Class.forName("com.mysql.jdbc.Driver");
					Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");

					PreparedStatement ps = con.prepareStatement("select * from contactus ");
					int count = 1;
				%>
				<table class="table">
					<tr bordercolor=black>
						<th>SR. NO.</th>
						<th>Name</th>
						<th>Email</th>
						<th>Message</th>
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
		<jsp:include page="admin_footer.jsp"></jsp:include>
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