
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.OrderTable" %>

<%
    String contextPath = request.getContextPath();

    List<OrderTable> orders =
        (List<OrderTable>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Orders | manaFood</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #050b07;
    color: #F2F5F2;
}

/* ================= NAVBAR ================= */

.navbar {
    width: 100%;
    background: #050b07;
    padding: 18px 4.5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid #263329;
}

.logo-section {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.logo {
    color: #ffffff;
    font-size: 29px;
    font-weight: 800;
    text-decoration: none;
    letter-spacing: -1px;
}

.logo span {
    color: #19e83d;
}

.tagline {
    color: #a5ada6;
    font-size: 14px;
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 35px;
}

.nav-links a {
    color: #ffffff;
    text-decoration: none;
    font-size: 16px;
    font-weight: 600;
    transition: 0.3s;
}

.nav-links a:hover {
    color: #19e83d;
}

.signup-btn {
    background: #19e83d;
    color: #ffffff !important;
    padding: 15px 24px;
    border-radius: 12px;
    font-weight: bold !important;
}

.signup-btn:hover {
    background: #13c932;
}

.profile-circle {
    width: 53px;
    height: 53px;
    border-radius: 50%;
    background: #14271c;
    border: 1px solid #31513b;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 27px;
    text-decoration: none;
    transition: 0.3s;
}

.profile-circle:hover {
    border-color: #19e83d;
    box-shadow: 0 0 12px rgba(25, 232, 61, 0.3);
}

/* ================= MAIN CONTAINER ================= */

.container {
    width: 90%;
    max-width: 1100px;
    margin: 40px auto;
}

h1 {
    margin-bottom: 25px;
    color: #F2F5F2;
    font-size: 32px;
}

/* ================= ORDER CARD ================= */

.order-card {
    background: #101b13;
    padding: 32px;
    border-radius: 15px;
    margin-bottom: 25px;
    border: 1px solid #263b2a;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.25);
    transition: 0.3s;
}

.order-card:hover {
    border-color: #19e83d;
    transform: translateY(-2px);
}

/* ================= ORDER INFORMATION ================= */

.order-info {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr)) auto;
    align-items: center;
    gap: 20px;
}

.info-label {
    color: #A5ADA6;
    font-size: 16px;
    margin-bottom: 9px;
}

.info-value {
    color: #F2F5F2;
    font-weight: bold;
    font-size: 18px;
    word-break: break-word;
}

/* ================= VIEW DETAILS BUTTON ================= */

.view-btn {
    display: inline-block;
    background: #19e83d;
    color: #050b07;
    padding: 15px 25px;
    border-radius: 7px;
    text-decoration: none;
    font-weight: bold;
    font-size: 16px;
    text-align: center;
    white-space: nowrap;
    transition: 0.3s;
}

.view-btn:hover {
    background: #16c934;
    box-shadow: 0 0 12px rgba(25, 232, 61, 0.3);
}

/* ================= EMPTY ORDERS ================= */

.empty {
    background: #101b13;
    text-align: center;
    padding: 55px 20px;
    border-radius: 12px;
    border: 1px solid #263b2a;
}

.empty h2 {
    color: #19e83d;
    margin-bottom: 12px;
}

.empty p {
    color: #A5ADA6;
}

.empty a {
    display: inline-block;
    margin-top: 22px;
    color: #050b07;
    background: #19e83d;
    padding: 12px 22px;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
}

.empty a:hover {
    background: #16c934;
}

/* ================= RESPONSIVE DESIGN ================= */

@media (max-width: 950px) {
    .order-info {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        row-gap: 25px;
    }

    .view-btn {
        justify-self: start;
    }
}

@media (max-width: 850px) {
    .navbar {
        flex-direction: column;
        gap: 20px;
    }

    .nav-links {
        justify-content: center;
        flex-wrap: wrap;
        gap: 18px;
    }
}

@media (max-width: 480px) {
    .container {
        width: 92%;
    }

    .order-card {
        padding: 20px;
    }

    .order-info {
        grid-template-columns: 1fr;
        gap: 20px;
    }

    .view-btn {
        width: 100%;
    }

    h1 {
        font-size: 27px;
    }

    .nav-links {
        gap: 13px;
    }

    .nav-links a {
        font-size: 13px;
    }

    .logo {
        font-size: 25px;
    }
}
</style>

</head>

<body>

    <!-- ================= NAVBAR ================= -->

    <nav class="navbar">

        <div class="logo-section">

            <a href="<%= contextPath %>/callHome" class="logo">
                mana<span>Food.</span>
            </a>

            <p class="tagline">
                Delivering deliciousness to your doorstep
            </p>

        </div>

        <div class="nav-links">

            <a href="<%= contextPath %>/callHome">Home</a>

            <a href="<%= contextPath %>/location.jsp">Location</a>

            <a href="<%= contextPath %>/cart.jsp">Cart</a>

            <a href="<%= contextPath %>/login.html">Login</a>

            <a href="<%= contextPath %>/signup.html" class="signup-btn">
                Sign Up
            </a>

            <a href="<%= contextPath %>/profileServlet"
               class="profile-circle"
               title="Profile">👤</a>

        </div>

    </nav>


    <!-- ================= MY ORDERS ================= -->

    <div class="container">

        <h1>My Orders</h1>

        <% if (orders == null || orders.isEmpty()) { %>

            <div class="empty">

                <h2>No Orders Yet!</h2>

                <p>You haven't placed any orders yet.</p>

                <a href="<%= contextPath %>/callHome">
                    Explore Restaurants
                </a>

            </div>

        <% } else { %>

            <% for (OrderTable order : orders) { %>

                <div class="order-card">

                    <div class="order-info">

                        <!-- ORDER DATE -->

                        <div>

                            <p class="info-label">Order Date</p>

                            <p class="info-value">
                                <%= order.getOrderDate() %>
                            </p>

                        </div>


                        <!-- TOTAL AMOUNT -->

                        <div>

                            <p class="info-label">Total Amount</p>

                            <p class="info-value">
                                &#8377;<%= String.format("%.2f",
                                    order.getTotalAmount()) %>
                            </p>

                        </div>


                        <!-- PAYMENT METHOD -->

                        <div>

                            <p class="info-label">Payment Method</p>

                            <p class="info-value">
                                <%= order.getPaymentType() == null
                                    ? "Not Available"
                                    : order.getPaymentType() %>
                            </p>

                        </div>


                        <!-- VIEW ORDER DETAILS -->

                        <a class="view-btn"
                           href="<%= contextPath %>/orderDetails?orderId=<%= order.getOrderId() %>">
                            View Order Details
                        </a>

                    </div>

                </div>

            <% } %>

        <% } %>

    </div>

</body>
</html>
