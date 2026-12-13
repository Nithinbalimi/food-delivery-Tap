
package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoImp.OrderTableDaoImp;
import com.tap.model.OrderTable;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/myOrders")
public class MyOrdersServlet extends HttpServlet {

    private OrderTableDaoImp orderTableDao = new OrderTableDaoImp();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        // First visit: show the intro video
        if (!"true".equals(req.getParameter("showOrders"))) {
            req.getRequestDispatcher("/myOrdersIntro.jsp").forward(req, resp);
            return;
        }

        // After video: display orders
        User user = (User) session.getAttribute("user");

        OrderTableDaoImp dao = new OrderTableDaoImp();
        List<OrderTable> orders = dao.getOrdersByUserId(user.getId());

        req.setAttribute("orders", orders);
        req.getRequestDispatcher("/myOrders.jsp").forward(req, resp);
    }
}
