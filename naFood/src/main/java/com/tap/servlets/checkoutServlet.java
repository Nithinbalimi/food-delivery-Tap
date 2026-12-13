
package com.tap.servlets;

import java.io.IOException;
import java.util.HashMap;

import com.tap.daoImp.OrderItemDaoImp;
import com.tap.daoImp.OrderTableDaoImp;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.OrderItem;
import com.tap.model.OrderTable;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkoutServlet")
public class checkoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {
    	System.out.println("checkout servlet");
        String contextPath = req.getContextPath();

        HttpSession session = req.getSession(false);

        // Check whether the session exists
        if (session == null) {
            resp.sendRedirect(contextPath + "/login.html");
            return;
        }

        // Get logged-in user
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect(contextPath + "/login.html");
            return;
        }

        // Get cart
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItem() == null
                || cart.getItem().isEmpty()) {

            resp.sendRedirect(contextPath + "/cart.jsp");
            return;
        }

        // Get restaurant ID
        Object restaurantObject = session.getAttribute("restaurantId");

        if (!(restaurantObject instanceof Integer)) {
            resp.sendRedirect(contextPath + "/cart.jsp");
            return;
        }

        int userId = user.getId();
        int restaurantId = (Integer) restaurantObject;

        // Get payment method from checkout.jsp
        String paymentMethod = req.getParameter("paymentMethod");

        // Database ENUM accepts only these two values
        if (paymentMethod == null ||
                (!paymentMethod.equals("cash")
                && !paymentMethod.equals("Online"))) {

            resp.sendRedirect(contextPath + "/checkout.jsp");
            return;
        }

        // Calculate subtotal
        HashMap<Integer, CartItem> items = cart.getItem();

        double subtotal = 0.0;

        for (CartItem cartItem : items.values()) {

            double itemTotal =
                    cartItem.getPrice() * cartItem.getQuantity();

            subtotal += itemTotal;
        }

        // Calculate GST and delivery charge
        double gst = subtotal * 0.05;

        double deliveryCharge = subtotal > 0 ? 40.00 : 0.00;

        double grandTotal = subtotal + gst + deliveryCharge;

        // Create order
        OrderTable orderTable = new OrderTable(
                userId,
                grandTotal,
                "paid",
                paymentMethod,
                restaurantId
        );

        OrderTableDaoImp orderTableDaoImp =
                new OrderTableDaoImp();

        int orderTableId =
                orderTableDaoImp.addOrderTable(orderTable);

        // Check whether order was inserted
        if (orderTableId <= 0) {
            resp.sendRedirect(contextPath + "/checkout.jsp");
            return;
        }

        // Insert order items
        OrderItemDaoImp orderItemDaoImp =
                new OrderItemDaoImp();

        for (CartItem cartItem : items.values()) {

            int menuId = cartItem.getMenuId();

            int quantity = cartItem.getQuantity();

            // Calculate each item's total separately
            double itemTotal =
                    cartItem.getPrice() * quantity;

            OrderItem orderItem = new OrderItem(
                    quantity,
                    itemTotal,
                    orderTableId,
                    menuId
            );

            orderItemDaoImp.addOrderItem(orderItem);
        }

        // Clear cart after placing order
        session.removeAttribute("cart");
        session.removeAttribute("restaurantId");

        // Redirect to order confirmation page
        resp.sendRedirect(contextPath + "/orderConformPage.html");
    }
}
