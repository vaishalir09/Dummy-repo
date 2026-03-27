package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/clog")
public class CustomerLoginServlet extends HttpServlet{
    @Override
	protected void doPost(HttpServletRequest req , HttpServletResponse res) throws ServletException, IOException {

        String cname = req.getParameter("c_name");
        String cpwd = req.getParameter("c_pwd");

        CustomerLoginDAO dao = new CustomerLoginDAO();
        CustomerBean cbean = dao.checkCustomerLogin(cname, cpwd);
	if(cbean==null){
		req.setAttribute("msg", "Invalid Customer login Credentials");
		req.getRequestDispatcher("CustomerLogin.html").forward(req, res);;
	}else
	{
		HttpSession session = req.getSession();
		session.setAttribute("cbean", cbean);
		req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
	}
	}
}
