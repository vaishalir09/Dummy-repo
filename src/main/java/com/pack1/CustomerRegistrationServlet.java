package com.pack1;

import java.io.IOException;
import java.rmi.ServerException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/reg")
public class CustomerRegistrationServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException{
		CustomerBean  cb = new CustomerBean();
		cb.setC_name(req.getParameter("cname"));
		cb.setC_pwd(req.getParameter("cpwd"));
		cb.setC_fname(req.getParameter("cfname"));
		cb.setC_lname(req.getParameter("clname"));
		cb.setC_mail(req.getParameter("cmail"));
		cb.setC_phn(req.getParameter("cphn"));
		
		CustomerRegisterDAO regDAO_obj = new CustomerRegisterDAO();
		   int rowCount = regDAO_obj.insert_UserData(cb);
		   if(rowCount > 0) {
			   req.setAttribute("msg", "Customer Registered Successfully!");
			   req.getRequestDispatcher("Register.jsp").forward(req, res);
		   }
		   else {
			   req.setAttribute("msg", "Customer Registered Failed!");
		   req.getRequestDispatcher("Register.jsp").forward(req, res);
		   }
	 

	   }
	}


