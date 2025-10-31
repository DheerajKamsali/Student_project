package com.student.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import com.student.dao.StudentDAO;
import com.student.dao.StudentDAOImpl;
import com.student.dto.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/forgotPassword")
public class ForgotPassword extends HttpServlet{
	

	  @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
          
    	   StudentDAO sdao=new StudentDAOImpl();
    	  // PrintWriter out=resp.getWriter();
    	   resp.setContentType("text/html");
    	   Student s=sdao.getStudent(Long.parseLong(req.getParameter("phone")),req.getParameter("mail"));
    	   if(s!=null) {
    		if(req.getParameter("password").equals(req.getParameter("confirm"))) {
    		  if(s.getPassword().equals(req.getParameter("password"))) {
    			  //out.println("<h2>this password is already been used</h2>");
    			 req.setAttribute("error", "this password already been used");
    			 RequestDispatcher rd=req.getRequestDispatcher("forgotPassword.jsp");
    			 rd.forward(req, resp);
    			  
    		  }
    		  else {
    			  s.setPassword(req.getParameter("password"));
    			  if(sdao.updateStudent(s)) {
    				  //out.println("<h2>password changed succesfully!!!!</h2>");
    				  req.setAttribute("success", "Password changed succesfully");
    	    			 RequestDispatcher rd=req.getRequestDispatcher("Login.jsp");
    	    			 rd.forward(req, resp);
    			  }
    			  else {
    				  //out.println("<h2>failed to update password</h2>");
    				  req.setAttribute("error", "failed to update password");
    	    			 RequestDispatcher rd=req.getRequestDispatcher("forgotPassword.jsp");
    	    			 rd.forward(req, resp);
    			  }
    		  }
    		
     	   }else {
     		   
     		  //out.println("<h2>password mismatched</h2>");
     		  req.setAttribute("error", "password mismatched");
 			 RequestDispatcher rd=req.getRequestDispatcher("forgotPassword.jsp");
 			 rd.forward(req, resp);
     	   }
    	   
	     }else {
	    	// out.println("<h2>failed to update</h2>");
	    	 req.setAttribute("error", "failed to update password");
			 RequestDispatcher rd=req.getRequestDispatcher("forgotPassword.jsp");
			 rd.forward(req, resp);
	  }
	}
}
