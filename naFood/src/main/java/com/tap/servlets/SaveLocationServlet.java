
package com.tap.servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/saveLocation")
public class SaveLocationServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse resp)
					throws ServletException, IOException {

		HttpSession session = req.getSession();

		String deliveryLocation =req.getParameter("deliveryLocation");

		String latitude = req.getParameter("latitude");
		String longitude = req.getParameter("longitude");

		if (deliveryLocation == null ||deliveryLocation.trim().isEmpty()) {

			resp.sendRedirect(req.getContextPath() + "/location.jsp");
			return;
		}

		session.setAttribute("deliveryLocation",deliveryLocation.trim());

		session.setAttribute("latitude", latitude);
		session.setAttribute("longitude", longitude);

		resp.sendRedirect(req.getContextPath() + "/location.jsp?saved=true");
	}
}
