package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoImp.RestaurantDaoImp;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/callHome")

public class RestaurantSrvlet extends HttpServlet{
	@Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

		//intro video
		
		 String introShown = req.getParameter("introShown");

	        if (!"true".equals(introShown)) {
	            req.getRequestDispatcher("/intro.jsp")
	               .forward(req, resp);
	            return;
	        }
		
		
		
		
        RestaurantDaoImp restaurantDaoImp = new RestaurantDaoImp();

        List<Restaurant> allRestaurant =
                restaurantDaoImp.getAllRestaurant();

        req.setAttribute("restaurantList", allRestaurant);

        req.getRequestDispatcher("/home.jsp")
           .forward(req, resp);
	}
}
