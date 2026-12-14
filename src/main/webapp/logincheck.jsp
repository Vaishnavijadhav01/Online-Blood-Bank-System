<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" %>
    <%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");

String acctype=request.getParameter("acctype");
String username=request.getParameter("username");
String password=request.getParameter("password");
if(acctype.equals("admin")){
	if(username.equals("admin")||username.equals("Admin") && password.equals("admin@123")||password.equals("Admin@123") ){
		session.setAttribute("admin","admin");
		//session.setMaxInactiveInterval(60); 
		%>
		<script>
		alert("Admin Login successful");
		location.href="Add Blood Bank.jsp";
		</script>
		<%
	}
	
}else if(acctype.equals("bb")){
	
	  
    PreparedStatement ps=con.prepareStatement("select * from bloodbank where username=? and password=?");
    ps.setString(1, username);
    ps.setString(2, password);
    ResultSet rs=ps.executeQuery();
    if(rs.next()){
    	session.setAttribute("bloodbank",username);
    	
    	session.setAttribute("bloodbankname",rs.getString(2));
    	
    	%>
		<script>
		alert("Blood Bank Login successful");
		location.href="User Details.jsp";
		</script>
		<%
		
    }
}else if(acctype.equals("user")){
	PreparedStatement ps=con.prepareStatement("select * from user where username=? and password=?");
    ps.setString(1, username);
    ps.setString(2, password);
    ResultSet rs=ps.executeQuery();
    if(rs.next()){
    	
    	session.setAttribute("user",username);

    	session.setAttribute("username",rs.getString(2));
		
    	%>
		<script>
		alert("User Login successful");
		location.href="Blood Request.jsp";
		</script>
		<%
		
    }
}	
	%>
	<script>
	
	alert("Please Check User name and Password");
	location.href="Login.jsp";
	</script>
	<%



%>