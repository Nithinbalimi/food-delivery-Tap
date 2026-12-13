
package com.tap.servlets;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.tap.daoImp.OrderTableDaoImp;
import com.tap.daoImp.OrderItemDaoImp;
import com.tap.daoImp.MenuDaoImp;

import com.tap.model.OrderTable;
import com.tap.model.OrderItem;
import com.tap.model.Menu;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderDetails")
public class OrderDetailsServlet extends HttpServlet {

    private OrderTableDaoImp orderTableDao = new OrderTableDaoImp();
    private OrderItemDaoImp orderItemDao = new OrderItemDaoImp();
    private MenuDaoImp menuDao = new MenuDaoImp();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Get selected order ID
        String orderIdParam = req.getParameter("orderId");

        if (orderIdParam == null || orderIdParam.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/myOrders");
            return;
        }

        int orderId;

        try {
            orderId = Integer.parseInt(orderIdParam);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/myOrders");
            return;
        }

        // Fetch selected order
        OrderTable order = orderTableDao.getOrderTable(orderId);

        if (order == null) {
            resp.sendRedirect(req.getContextPath() + "/myOrders");
            return;
        }

        // Verify that this order belongs to the logged-in user
        if (order.getUserId() != user.getId()) {
            resp.sendRedirect(req.getContextPath() + "/myOrders");
            return;
        }

        // Fetch order items
        List<OrderItem> orderItems =
                orderItemDao.getOrderItemsByOrderId(orderId);

        // Fetch menu details for each order item
        Map<Integer, Menu> menuDetails = new HashMap<>();

        for (OrderItem item : orderItems) {

            Menu menu = menuDao.getMenu(item.getMenuId());

            if (menu != null) {
                menuDetails.put(item.getMenuId(), menu);
            }
        }

        req.setAttribute("order", order);
        req.setAttribute("orderItems", orderItems);
        req.setAttribute("menuDetails", menuDetails);

        req.getRequestDispatcher("/orderDetails.jsp").forward(req, resp);
    }
}
