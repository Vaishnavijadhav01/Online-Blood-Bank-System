<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*" %>
    
    <% 
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
    

    String bname=request.getParameter("name");
    String registrationno=request.getParameter("registrationno");
    String email=request.getParameter("email");
    String contactno=request.getParameter("contactno");
    String address=request.getParameter("address");
    String username=request.getParameter("username");
    String password=request.getParameter("password");
    
    PreparedStatement ps=con.prepareStatement("insert into bloodbank(name, regno, email, contactno, address, username, password) values(?,?,?,?,?,?,?)");
    
    ps.setString(1,bname);
    ps.setString(2,registrationno);
    ps.setString(3,email);
    ps.setString(4,contactno);
    ps.setString(5,address);
    ps.setString(6,username);
    ps.setString(7,password);
    
    int done=ps.executeUpdate();
    
    if(done>0)
    {
    	

         ps=con.prepareStatement("insert into stock(bname, A_pos, A_neg, B_pos, B_neg, AB_pos, AB_neg, O_pos, O_neg) values(?,'0','0','0','0','0','0','0','0')");
        
        ps.setString(1,bname);
        
         done=ps.executeUpdate();
        if(done>0){
    	
    %>
    
    
    <script type="text/javascript">
alert("Registraton Successful");
location.href="Add Blood Bank.jsp";
    </script>
    <% 	
    }
    else
    {
    	%>
        
        
        <script type="text/javascript">
    alert("Registraton Failed");
    location.href="Add Blood Bank.jsp";
        </script>
        <% 	
    }
    }
    
    
    
    
    
    %>
