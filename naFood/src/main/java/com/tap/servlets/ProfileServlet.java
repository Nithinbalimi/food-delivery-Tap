package com.tap.servlets;

import java.io.IOException;

import com.tap.daoImp.UserDaoImp;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profileServlet")
public class ProfileServlet extends HttpServlet {

	private UserDaoImp userDao = new UserDaoImp();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {

	    HttpSession session = req.getSession(false);

	    User user = null;

	    if (session != null) {
	        user = (User) session.getAttribute("user");
	    }

	    // Check whether the user is logged in
	    if (user == null) {
	        resp.sendRedirect(req.getContextPath() + "/login.html");
	        return;
	    }

	    // Check whether the video has already played
	    String videoPlayed = req.getParameter("videoPlayed");

	    if (!"true".equals(videoPlayed)) {

	        req.getRequestDispatcher("/profile-intro.jsp")
	           .forward(req, resp);

	        return;
	    }

	    // Video has played, open profile page
	    req.getRequestDispatcher("/profile.jsp")
	       .forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding("UTF-8");

		HttpSession session = req.getSession(false);

		User user = (User) session.getAttribute("user");

		if (user == null) {
			resp.sendRedirect(req.getContextPath() + "/login.html");
			return;
		}

		String action = req.getParameter("action");

		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String mobileString = req.getParameter("mobile");
		String address = req.getParameter("address");

		name = name.trim();
		email = email.trim();
		mobileString = mobileString.trim();
		address = address.trim();

		long mobile;

		try {
			mobile = Long.parseLong(mobileString);
		} catch (NumberFormatException e) {
			resp.sendError(
					HttpServletResponse.SC_BAD_REQUEST,
					"Invalid mobile number"
					);
			return;
		}

		user.setName(name);
		user.setEmail(email);
		user.setMobile(mobile);
		user.setAddres(address);

		userDao.updateUser(user);

		session.setAttribute("user", user);

		resp.sendRedirect(req.getContextPath() + "/profileServlet");
	}
}