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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		
		UserDaoImp userDaoImp = new UserDaoImp();
		User user = userDaoImp.getUserbyEmail(email);
		
		if (user == null) {
		       resp.sendRedirect("signup.html");
		       return;
		}
		
		String dbpassword = user.getPassword();
		
//		boolean checkpw = BCrypt.checkpw(password, dbpassword);
//		
//		if(BCrypt.checkpw(password, dbpassword)) {
//			session.setAttribute("user", user);
//			resp.sendRedirect("callHome");
//		}else {
//			resp.sendRedirect("signup.html");
//		}
		
		if(password.equals(dbpassword)) {
			session.setAttribute("user", user);
			resp.sendRedirect("callHome");
		}else {
			resp.sendRedirect("signup.html");
		}
		
		
	}
}
