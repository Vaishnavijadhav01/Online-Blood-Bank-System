<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*" %>
    
    <% 
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
    

    String email=request.getParameter("email");
    String mobile=request.getParameter("mobile");
    
    
    PreparedStatement ps=con.prepareStatement("insert into campreq(email,mobile) values(?,?)");
    
    ps.setString(1,email);
    ps.setString(2,mobile);
    
    int done=ps.executeUpdate();
    
    if(done>0)
    {
    %>
    
    
    <script type="text/javascript">
alert("Request Subitted Successfully");
location.href="Home.jsp";
    </script>
    <% 	
    }
    else
    {
    	%>
        
        
        <script type="text/javascript">
    alert("Request Failed");
    location.href="Home.jsp";
        </script>
        <% 	
    }
    
    
    
    
    
    
    %>
