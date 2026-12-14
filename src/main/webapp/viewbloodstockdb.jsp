<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="java.sql.*"%>

<%
try{
String bname=request.getParameter("bname");

%>
<div class="col-sm-12 col-md-12 col-xl-120" >
<h3 align="center"><b>*Stock In <%=bname %>*</b></h3>
 <% 
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
    
    PreparedStatement ps=con.prepareStatement("select * from stock where bname=?");
    ps.setString(1, bname);
%>
	<table class="table  table-striped" border="3">
		<tr bordercolor=black>
			<th>A+</th>
			<th>A-</th>
			<th>B+</th>
			<th>B-</th>
			<th>AB+</th>
			<th>AB-</th>
			<th>O+</th>
			<th>O-</th>
		</tr>
		<%
ResultSet rs=ps.executeQuery();
while(rs.next())
{
	


%>
		<tr>
			<td><%=rs.getString(2) %></td>
			<td><%=rs.getString(3) %></td>
			<td><%=rs.getString(4) %></td>
			<td><%=rs.getString(5) %></td>
			<td><%=rs.getString(6) %></td>
			<td><%=rs.getString(7) %></td>
			<td><%=rs.getString(8) %></td>
			<td><%=rs.getString(9) %></td>
		</tr>
		<%
}



%>



	</table>
	<br>
<br><br><br><br><br><br>

</div>
<%}catch(Exception e){
out.print(e);
}%>