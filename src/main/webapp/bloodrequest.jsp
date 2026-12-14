<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" import="java.sql.*"%>

<%
	Class.forName("com.mysql.jdbc.Driver");
	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1", "root", "root");

	String name = request.getParameter("name");
	String dateofbirth = request.getParameter("dateofbirth");
	String gender = request.getParameter("gender");
	String donorcontactno = request.getParameter("donorcontactno");
	String bbank = request.getParameter("bbank");
	String bloodgroup = request.getParameter("bloodgroup");
	String dateofneed = request.getParameter("dateofneed");
	String quantity = request.getParameter("quantity");
	String hname = request.getParameter("hname");
	String contactno = request.getParameter("contactno");
	String address = request.getParameter("address");

	PreparedStatement ps = con.prepareStatement(
			"insert into bloodrequest (patient_name,DOB,gender,donorcontactno,bloodbank,blood_group,dateofneed,quantity,hospital_name,hospital_mob,hospital_address,entry_date) values(?,?,?,?,?,?,?,?,?,?,?,curdate())");

	ps.setString(1, name);
	ps.setString(2, dateofbirth);
	ps.setString(3, gender);
	ps.setString(4, donorcontactno);
	ps.setString(5, bbank);
	ps.setString(6, bloodgroup);
	ps.setString(7, dateofneed);
	ps.setString(8, quantity);
	ps.setString(9, hname);
	ps.setString(10, contactno);
	ps.setString(11, address);

	int done = ps.executeUpdate();

	if (done > 0) {
%>


<script type="text/javascript">
	alert("Request Submitted Successfully");
	location.href = "Blood Request.jsp";
</script>
<%
	} else {
%>


<script type="text/javascript">
	alert("Request Failed");
	location.href = "Blood Request.jsp";
</script>
<%
	}
%>
