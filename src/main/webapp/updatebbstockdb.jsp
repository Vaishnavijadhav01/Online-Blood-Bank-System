<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*" %>
    
    <%
        	Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bbms?characterEncoding=latin1","root","root");
            

            String bname=request.getParameter("bname");
            int A_pos=Integer.parseInt(request.getParameter("A_pos"));
        	String oper = request.getParameter("aposoperation");

        	int A_posqty = Integer.parseInt(request.getParameter("A_posqty"));

        	if(oper.equals("Add")){
        		if(A_posqty<0){
        			A_posqty=0;
        		}
        		A_pos=A_pos+A_posqty;
        	
        	}else{
        		if(A_posqty<0){
        			A_posqty=0;
        		}
        		A_pos=A_pos-A_posqty;
                		
        	}
        	
        	
        	int A_neg=Integer.parseInt(request.getParameter("A_neg"));
        	String oper1 = request.getParameter("anegoperation");

        	int A_negqty = Integer.parseInt(request.getParameter("A_negqty"));

        	if(oper1.equals("Add")){
        		if(A_negqty<0){
        			A_negqty=0;
        		}
        		A_neg=A_neg+A_negqty;
        	
        	}else{
        		if(A_negqty<0){
        			A_negqty=0;
        		}
        		A_neg=A_neg-A_negqty;
                		
        	}


            int B_pos=Integer.parseInt(request.getParameter("B_pos"));
        	String oper2 = request.getParameter("bposoperation");

        	int B_posqty = Integer.parseInt(request.getParameter("B_posqty"));

        	if(oper2.equals("Add")){
        		if(B_posqty<0){
        			B_posqty=0;
        		}
        		B_pos=B_pos+B_posqty;
        	
        	}else{
        		if(B_posqty<0){
        			B_posqty=0;
        		}
        		B_pos=B_pos-B_posqty;
                		
        	}
        	
        	
        	int B_neg=Integer.parseInt(request.getParameter("B_neg"));
        	String oper3 = request.getParameter("bnegoperation");

        	int B_negqty = Integer.parseInt(request.getParameter("B_negqty"));

        	if(oper3.equals("Add")){
        		if(B_negqty<0){
        			B_negqty=0;
        		}
        		B_neg=B_neg+B_negqty;
        	
        	}else{
        		if(B_negqty<0){
        			B_negqty=0;
        		}
        		B_neg=B_neg-B_negqty;
                		
        	}        	
        	

        	
            int AB_pos=Integer.parseInt(request.getParameter("AB_pos"));
        	String oper4 = request.getParameter("abposoperation");

        	int AB_posqty = Integer.parseInt(request.getParameter("AB_posqty"));

        	if(oper4.equals("Add")){
        		if(AB_posqty<0){
        			AB_posqty=0;
        		}
        		AB_pos=AB_pos+AB_posqty;
        	
        	}else{
        		if(AB_posqty<0){
        			AB_posqty=0;
        		}
        		AB_pos=AB_pos-AB_posqty;
                		
        	}

        	
        	int AB_neg=Integer.parseInt(request.getParameter("AB_neg"));
        	String oper5 = request.getParameter("abnegoperation");

        	int AB_negqty = Integer.parseInt(request.getParameter("AB_negqty"));

        	if(oper5.equals("Add")){
        		if(AB_negqty<0){
        			AB_negqty=0;
        		}
        		AB_neg=AB_neg+AB_negqty;
        	
        	}else{
        		if(AB_negqty<0){
        			AB_negqty=0;
        		}
        		AB_neg=AB_neg-AB_negqty;
                		
        	}   
        	
        	
        	
        	
            int O_pos=Integer.parseInt(request.getParameter("O_pos"));
        	String oper6 = request.getParameter("oposoperation");

        	int O_posqty = Integer.parseInt(request.getParameter("O_posqty"));

        	if(oper6.equals("Add")){
        		if(O_posqty<0){
        			O_posqty=0;
        		}
        		O_pos=O_pos+O_posqty;
        	
        	}else{
        		if(O_posqty<0){
        			O_posqty=0;
        		}
        		O_pos=O_pos-O_posqty;
                		
        	}
        	
        	
        	
        	int O_neg=Integer.parseInt(request.getParameter("O_neg"));
        	String oper7 = request.getParameter("onegoperation");

        	int O_negqty = Integer.parseInt(request.getParameter("O_negqty"));

        	if(oper7.equals("Add")){
        		if(O_negqty<0){
        			O_negqty=0;
        		}
        		O_neg=O_neg+O_negqty;
        	
        	}else{
        		if(O_negqty<0){
        			O_negqty=0;
        		}
        		O_neg=O_neg-O_negqty;
                		
        	}
        	
        	
        
        	
      PreparedStatement ps=null;			
        	PreparedStatement ps1 = con
        			.prepareStatement("update stock set  A_pos=?, A_neg=?, B_pos=?, B_neg=?, AB_pos=?, AB_neg=?, O_pos=?, O_neg=? where bname=?");

        	ps1.setInt(1, A_pos);
        	ps1.setInt(2, A_neg);
        	ps1.setInt(3, B_pos);
        	ps1.setInt(4, B_neg);
        	ps1.setInt(5, AB_pos);
        	ps1.setInt(6, AB_neg);
        	ps1.setInt(7, O_pos);
        	ps1.setInt(8, O_neg);
        	ps1.setString(9, bname);
        	int done = ps1.executeUpdate();

        	
        
        	ps=con.prepareStatement("insert into stocktrans(bname, A_pos, A_pos_op, A_pos_qty, A_neg, A_neg_op, A_neg_qty, B_pos, B_pos_op, B_pos_qty, B_neg, B_neg_op, B_neg_qty, AB_pos, AB_pos_op, AB_pos_qty, AB_neg, AB_neg_op, AB_neg_qty, O_pos, O_pos_op, O_pos_qty, O_neg, O_neg_op, O_neg_qty, entry_date)values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,curdate())");
            		
            		ps.setString(1, bname);
            		ps.setInt(2,    A_pos);
            		ps.setString(3, oper);
            		ps.setInt(4,    A_posqty);
            		ps.setInt(5,    A_neg);
            		ps.setString(6, oper1);
            		ps.setInt(7,    A_negqty);
            		ps.setInt(8,    B_pos);
            		ps.setString(9, oper2);
            		ps.setInt(10,   B_posqty);
            		ps.setInt(11,   B_neg);
            		ps.setString(12,oper3);
            		ps.setInt(13,   B_negqty);
            		ps.setInt(14,   AB_pos);
            		ps.setString(15,oper4);
            		ps.setInt(16,   AB_posqty);
            		ps.setInt(17,   AB_neg);
            		ps.setString(18,oper5);
            		ps.setInt(19,   AB_negqty);
            		ps.setInt(20,   O_pos);
            		ps.setString(21,oper6);
            		ps.setInt(22,   O_posqty);
            		ps.setInt(23,   O_neg);
            		ps.setString(24,oper7);
            		ps.setInt(25,   O_negqty);
            		
            		int done1=ps.executeUpdate();
            		if(done1>0)
            		{
                		
                		%>        		
                		<script>        		
                		alert("Stock Has Been Updated Successfully");
                		location.href="stockupdate.jsp";
                		</script>
                		<%
              		     response.sendRedirect("stockupdate.jsp");
                	    }
        %>