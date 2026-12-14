<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@page import="java.sql.*"%>

<table class="table table-striped"
	style="margin-top: -504px; margin-left: -20px;">
	<tr>

		<!-- uid, cust_name, email_id, mob, address, city, pin, country, password, oid, userid, grandtotal, status -->
		<th>SR NO.</th>
		<th>Date</th>
		<th>A+</th>
		<th>In/Out</th>
		<th>Qty</th>
		<th>A-</th>
		<th>In/Out</th>
		<th>Qty</th>
		<th>B+</th>
		<th>In/Out</th>
		<th>Qty</th>
		<th>B-</th>
		<th>In/Out</th>
		<th>Qty</th>
		<th>AB+</th>
		<th>In/Out</th>
		<th>Qty</th>
		<th>AB-</th>
		<th>In/Out</th>
		<th>Qty</th>
		<th>O+</th>
		<th>In/Out</th>
		<th>Qty</th>
		<th>O-</th>
		<th>In/Out</th>
		<th>Qty</th>
	</tr>
	<%
		try {
			PreparedStatement ps = null;
			ResultSet rs = null;

			Class.forName("com.mysql.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");
			String bname = request.getParameter("bname");
			String from = request.getParameter("from");
			String to = request.getParameter("to");

			if (!from.equals(null) && !to.equals(null)) {

				ps = con.prepareStatement("select * from stocktrans where bname=? AND entry_date between ? AND ?");
				ps.setString(1, bname);
				ps.setString(2, from);
				ps.setString(3, to);

			}

			rs = ps.executeQuery();
			int count = 1;
			while (rs.next()) {
	%>
	<tr>
		<td><%=count%></td>
		<td><%=rs.getString(27)%>
		<td><%=rs.getString(3)%></td>
		<td>
			<%
				if (rs.getString(4).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(5)%></td>
		<td><%=rs.getString(6)%></td>
		<td>
			<%
				if (rs.getString(7).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(8)%></td>
		<td><%=rs.getString(9)%></td>
		<td>
			<%
				if (rs.getString(10).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(11)%></td>
		<td><%=rs.getString(12)%></td>
		<td>
			<%
				if (rs.getString(13).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(14)%></td>
		<td><%=rs.getString(15)%></td>
		<td>
			<%
				if (rs.getString(16).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(17)%></td>
		<td><%=rs.getString(18)%></td>
		<td>
			<%
				if (rs.getString(19).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(20)%></td>
		<td><%=rs.getString(21)%></td>
		<td>
			<%
				if (rs.getString(22).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(23)%></td>
		<td><%=rs.getString(24)%></td>
		<td>
			<%
				if (rs.getString(25).equals("Add")) {
							out.print("IN");
						} else {
							out.print("OUT");
						}
			%>
		</td>
		<td><%=rs.getString(26)%></td>
	</tr>
	<%
		count++;
			}
	%>

</table>




<%
	} catch (Exception e) {
		System.out.println(e);
	}
%>