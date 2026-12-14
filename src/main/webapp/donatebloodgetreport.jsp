<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*" %>
   
<table class="table table-striped">
<tr>

<!-- uid, cust_name, email_id, mob, address, city, pin, country, password, oid, userid, grandtotal, status -->
<th>Sr.No.</th><th>Donor Name</th><th>DOB </th><th>Last Donation Date</th><th>Blood Group</th><th>Contact</th><th>Entry Date</th></tr>
<%

try{
	PreparedStatement ps=null;
	ResultSet rs=null;
	
	Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms","root","root");
    
	
String from=request.getParameter("from");
String to=request.getParameter("to");


if(!from.equals(null) && !to.equals(null) ){

  ps=con.prepareStatement("select * from donateblood where entry_date between ? AND ?");
    ps.setString(1, from);
    ps.setString(2, to);
    
    
}    
    
     
                                 rs=ps.executeQuery();
                                int count=1;
                                while(rs.next()){
                              %>
<tr><td><%=count %></td><td><%=rs.getString(2) %></td><td><%=rs.getString(3) %></td><td><%=rs.getString(6) %></td><td><%=rs.getString(7) %></td><td><%=rs.getString(8) %></td><td><%=rs.getString(10) %></td></tr>
<%
count++;
                                } %>

</table>




<%}
catch(Exception e){
System.out.println(e);
}
%>