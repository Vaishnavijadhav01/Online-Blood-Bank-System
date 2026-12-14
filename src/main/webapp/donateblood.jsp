<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*" %>
    
    <% 
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
    

    String name=request.getParameter("name");
    String dateofbirth=request.getParameter("dateofbirth");
    String gender=request.getParameter("gender");
    String lastdonation=request.getParameter("lastdonation");
    String frequency=request.getParameter("frequency");
    if(frequency.equals("yet_to_donate")){
    	lastdonation=null;	
    }
    
    
    String bloodgroup=request.getParameter("bloodgroup");
	String contactno=request.getParameter("contactno");
    String address=request.getParameter("address");

    String query="insert into donateblood (donor_name, DOB, gender, frequency, lastdonation, bloodgroup, contact_no, address, entry_date) values(?,?,?,?,?,?,?,?,curdate())";
    PreparedStatement ps=con.prepareStatement(query);
    
    ps.setString(1,name);
    ps.setString(2,dateofbirth);
    ps.setString(3,gender);
    ps.setString(4,frequency);
    ps.setString(5,lastdonation);
    ps.setString(6,bloodgroup);
    ps.setString(7,contactno);
    ps.setString(8,address); 
   
    System.out.print(query);
    int done=ps.executeUpdate();
    
    if(done>0)
    {
    %>
    
    
    <script type="text/javascript">
alert("Thank You..");
location.href="Donate blood.jsp";
    </script>
    <% 	
    }
    else
    {
    	%>
        
        
        <script type="text/javascript">
    alert("Request Failed");
    location.href="Donate blood.jsp";
        </script>
        <% 	
    }
    
    
    
    
    
    
    %>
