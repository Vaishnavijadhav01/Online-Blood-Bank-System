<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*" %>

     <% 
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
    
    
    String uname=request.getParameter("name");
    String gender=request.getParameter("gender");
    String dateofbirth=request.getParameter("dateofbirth");
    String bloodgroup=request.getParameter("bloodgroup");
    String frequency=request.getParameter("frequency");
    String lastdonation=request.getParameter("lastdonation");
    String email=request.getParameter("email");
    String mobile=request.getParameter("mobile");
    String address=request.getParameter("address");
    String city=request.getParameter("city");
    String district=request.getParameter("district");
    String zip=request.getParameter("zip");
    String username=request.getParameter("username");
    String password=request.getParameter("password");
    String confirm_password=request.getParameter("confirm_password");
    
    PreparedStatement ps=con.prepareStatement("insert into user(uname,gender,dateofbirth,bloodgroup,frequency,lastdonation,email,mobile,address,city,district,zip,username,password) values(?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
    
    ps.setString(1,uname);
    ps.setString(2,gender);
    ps.setString(3,dateofbirth);
    ps.setString(4,bloodgroup);
    ps.setString(5,frequency);
    ps.setString(6,lastdonation);
    ps.setString(7,email);
    ps.setString(8,mobile);
    ps.setString(9,address);
    ps.setString(10,city);
    ps.setString(11,district);
    ps.setString(12,zip);
    ps.setString(13,username);
    ps.setString(14,password);
    
    int done=ps.executeUpdate();
    
    if(done>0)
    {
    %>
    <script type="text/javascript">
alert("User Registraton Successful");
location.href="Registration Form.jsp";
    </script>
     <%
    }
    else
    {
    	%>
        
        
        <script type="text/javascript">
    alert("User Registraton Failed");
    location.href="Registration Form.jsp";
        </script>
        <% 	
    }
    
     
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    %>