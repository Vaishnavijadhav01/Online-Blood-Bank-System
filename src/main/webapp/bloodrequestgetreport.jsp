<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*" %>
   
<table class="table table-striped">
<tr>

<!-- uid, cust_name, email_id, mob, address, city, pin, country, password, oid, userid, grandtotal, status -->
<th>Sr.No.</th><th>Patient Name</th><th>DOB </th><th>Contact No.</th><th>Blood Group</th><th>Date Of Need</th><th>Quantity</th><th>Hospital Name</th><th>Hospital Contact</th><th>Entry Date</th></tr>
<%

try{
	PreparedStatement ps=null;
	ResultSet rs=null;
	
	Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
    
	
String from=request.getParameter("from");
String to=request.getParameter("to");


if(!from.equals(null) && !to.equals(null) ){

  ps=con.prepareStatement("select * from bloodrequest where entry_date between ? AND ? AND bloodbank=? AND status='Delivered' ");
  
    ps.setString(1, from);
    ps.setString(2, to);
    ps.setString(3, session.getAttribute("bloodbankname").toString());  
    
}    
    
     
                                 rs=ps.executeQuery();
                                int count=1;
                                while(rs.next()){
                              %>
<tr><td><%=count %></td><td><%=rs.getString(2) %></td><td><%=rs.getString(3) %></td><td><%=rs.getString(5) %></td><td><%=rs.getString(7) %></td><td><%=rs.getString(8) %></td><td><%=rs.getString(9) %></td><td><%=rs.getString(10) %></td><td><%=rs.getString(11) %></td><td><%=rs.getString(13) %></tr>
<%
count++;
                                } %>

</table>




<%}
catch(Exception e){
System.out.println(e);
}
%>