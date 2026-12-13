package com.tap.servlets;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.daoImp.UserDaoImp;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		long mobile = Long.parseLong(req.getParameter("mobile"));
		String address = req.getParameter("address");
		String password = req.getParameter("password");
		String role = req.getParameter("role");
		
//		String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(10));
//		System.out.print(hashpw.length());
//		System.out.print(hashpw);
		User user = new User(name,password , email, mobile, address, role);
		UserDaoImp userDaoImp = new UserDaoImp();
		int i=userDaoImp.addUser(user);
		
		if(i==1) {
//			session.setAttribute("user", user);
			resp.sendRedirect("login.html");
		}else {
			resp.sendRedirect("signup.html");
		}
		
	}

	
}
