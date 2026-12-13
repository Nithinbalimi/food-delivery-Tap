
package com.tap.servlets;

import java.io.IOException;

import com.tap.daoImp.MenuDaoImp;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cartServlet")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(req.getParameter("menuId"));
        int currentRestaurantId =
                Integer.parseInt(req.getParameter("restaurantId"));

        HttpSession session = req.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        Integer oldRestaurantId =
                (Integer) session.getAttribute("restaurantId");

        // Create a new cart if necessary or if the restaurant changes
        if (cart == null || oldRestaurantId == null
                || oldRestaurantId != currentRestaurantId) {

            cart = new Cart();

            session.setAttribute("restaurantId", currentRestaurantId);
        }

        String action = req.getParameter("action");

        if ("add".equals(action)) {

            addItemToCart(cart, req);

        } else if ("update".equals(action)) {

            updateItemInCart(cart, req);

        } else if ("delete".equals(action)) {

            deleteItemInCart(cart, req);

        }

        // Save the updated cart in the session
        session.setAttribute("cart", cart);

        // Redirect to cart page
        resp.sendRedirect(req.getContextPath() + "/cart.jsp");
    }

    private void addItemToCart(Cart cart, HttpServletRequest req) {

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        int quantity = Integer.parseInt(req.getParameter("quantity"));

        MenuDaoImp menuDaoImp = new MenuDaoImp();

        Menu menu = menuDaoImp.getMenu(menuId);

        if (menu != null) {

            CartItem cartItem = new CartItem(
                    menuId,
                    menu.getMenu_Restaurant_Id(),
                    menu.getItemName(),
                    menu.getPrice(),
                    quantity
            );

            cart.add(cartItem);
        }
    }

    private void updateItemInCart(Cart cart, HttpServletRequest req) {

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        int quantity = Integer.parseInt(req.getParameter("quantity"));

        cart.updateItem(menuId, quantity);
    }

    private void deleteItemInCart(Cart cart, HttpServletRequest req) {

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        cart.deleteItem(menuId);
    }
}
