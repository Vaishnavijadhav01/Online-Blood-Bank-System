<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Online Blood Bank System</title>
</head>
<body>
	<%
		String oldpass = request.getParameter("oldpass");
		String newpass = request.getParameter("newpass");

		Class.forName("com.mysql.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");
		PreparedStatement ps = null;
		int done = 0;
		if (session.getAttribute("user") != null) {
			ps = con.prepareStatement("update user set password=? where password=? AND username=?  ");
			ps.setString(1, newpass);
			ps.setString(2, oldpass);
			ps.setString(3, session.getAttribute("user").toString());
			System.out.println(session.getAttribute("user").toString());
			done = ps.executeUpdate();
		} else if (session.getAttribute("bloodbank") != null) {
			ps = con.prepareStatement("update bloodbank set password=? where password=? AND username=?  ");
			ps.setString(1, newpass);
			ps.setString(2, oldpass);
			ps.setString(3, session.getAttribute("bloodbank").toString());
			System.out.println(session.getAttribute("bloodbank").toString());
			done = ps.executeUpdate();
		}

		if (done > 0) {
	%>
	<script>
		alert("Password Changed Successfully");
		location.href = "Change Password.jsp";
	</script>
	<%
		} else {
	%>
	<script>
		alert("Password Not Changed Successfully");
		location.href = "Change Password.jsp";
	</script>
	<%
		}
	%>
</body>
</html>