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

@WebServlet("/login")
public class Login extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	 StudentDAO sdao=new StudentDAOImpl();
	// PrintWriter out=resp.getWriter();
	 Student s=sdao.getStudent(req.getParameter("mail"),req.getParameter("password"));
	 if(s!=null) {
		 //out.println("<h1>Login succesfull!!</h1>");
		 req.setAttribute("student", s);
		 req.setAttribute("success","Login succesfull!!!!");
		 RequestDispatcher rd=req.getRequestDispatcher("dashboard.jsp");
		 rd.forward(req, resp);
	  }
		
	  else {
		// out.print("<h1>Failed to Login</h2>");
		 req.setAttribute("error","Failed to login");
		 RequestDispatcher rd=req.getRequestDispatcher("Login.jsp");
		 rd.forward(req, resp);
	 }
	}

}
