<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*" %>
    
    <% 
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
    

    String name=request.getParameter("name");
    String email=request.getParameter("email");
    String message=request.getParameter("message");
    PreparedStatement ps=con.prepareStatement("insert into contactus(name,email,message) values(?,?,?)");
    
    ps.setString(1,name);
    ps.setString(2,email);
    ps.setString(3,message);
    
    int done=ps.executeUpdate();
    
    if(done>0)
    {
    %>
    
    
    <script type="text/javascript">
alert("Message Submitted Successfully");
location.href="Contact us.jsp";
    </script>
    <% 	
    }
    else
    {
    	%>
        
        
        <script type="text/javascript">
    alert("Message Not Submitted");
    location.href="Contact us.jsp";
        </script>
        <% 	
    }
    
    
    
    
    
    
    %>
