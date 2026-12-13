package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoImp.MenuDaoImp;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/callMenu")

public class MenuServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		MenuDaoImp menuDaoImp = new MenuDaoImp();
		
        int restaurantIdValue = Integer.parseInt(req.getParameter("restaurantId"));


        // Get menu items for selected restaurant
        List<Menu> allMenuByRestaurant =
                menuDaoImp.getAllMenuByRestaurant(restaurantIdValue);

        // Set request attribute
        req.setAttribute("menuList", allMenuByRestaurant);

        // Forward to menu.jsp
        req.getRequestDispatcher("/menu.jsp")
           .forward(req, resp);
	}
}
