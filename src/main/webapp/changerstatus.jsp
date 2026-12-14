<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="java.sql.*"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<% 
Class.forName("com.mysql.jdbc.Driver");
					Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");
					String sr=request.getParameter("sr");
					String status=request.getParameter("status");
					if(status.equals("Undelivered"))
					{
						status="Delivered";
					}
					else
					{
						status="Undelivered";
					}
					PreparedStatement ps = con.prepareStatement("update bloodrequest set status=? where SR_No=? ");
					ps.setString(1,status);
					ps.setString(2, sr);
					int done=ps.executeUpdate();
					if(done>0)
					{
						response.sendRedirect("View Blood Requests.jsp");
					}
					else
					{
						response.sendRedirect("View Blood Requests.jsp");
					}


					%>


</body>
</html>