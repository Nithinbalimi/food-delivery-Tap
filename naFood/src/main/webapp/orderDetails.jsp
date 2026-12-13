
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%@ page import="com.tap.model.OrderTable" %>
<%@ page import="com.tap.model.OrderItem" %>
<%@ page import="com.tap.model.Menu" %>

<%
    String contextPath = request.getContextPath();

    OrderTable order =
        (OrderTable) request.getAttribute("order");

    List<OrderItem> orderItems =
        (List<OrderItem>) request.getAttribute("orderItems");

    Map<Integer, Menu> menuDetails =
        (Map<Integer, Menu>) request.getAttribute("menuDetails");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Details | manaFood</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #050b07;
            color: #f2f5f2;
        }

        /* NAVBAR */

        .navbar {
            background: #070d09;
            padding: 18px 4.5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #263329;
        }

        .logo {
            color: white;
            font-size: 27px;
            font-weight: bold;
            text-decoration: none;
        }

        .logo span {
            color: #19e83d;
        }

        .tagline {
            color: #a5ada6;
            font-size: 14px;
            margin-top: 7px;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 30px;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }

        .nav-links a:hover {
            color: #19e83d;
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
            text-decoration: none;
        }

        .profile-avatar {
            position: relative;
            width: 23px;
            height: 27px;
            display: block;
        }

        .profile-avatar::before {
            content: "";
            position: absolute;
            width: 12px;
            height: 12px;
            background: #7950a8;
            border-radius: 50%;
            top: 0;
            left: 5.5px;
        }

        .profile-avatar::after {
            content: "";
            position: absolute;
            width: 21px;
            height: 13px;
            background: #7950a8;
            border-radius: 12px 12px 5px 5px;
            bottom: 0;
            left: 1px;
        }

        /* MAIN CONTAINER */

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        h1 {
            margin-bottom: 25px;
        }

        /* ORDER INFORMATION */

        .order-card {
            background: #101b13;
            border: 1px solid #263b2a;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
        }

        .order-card h2 {
            color: #19e83d;
            margin-bottom: 22px;
        }

        .order-info {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .info-label {
            color: #a5ada6;
            font-size: 14px;
            margin-bottom: 8px;
        }

        .info-value {
            color: white;
            font-weight: bold;
        }

        /* FOOD ITEMS */

        .item-card {
            background: #142019;
            border: 1px solid #263b2a;
            border-radius: 10px;
            padding: 18px;
            margin-bottom: 16px;

            display: flex;
            align-items: center;
            gap: 22px;
        }

        .food-image {
            width: 120px;
            height: 110px;
            object-fit: cover;
            border-radius: 9px;
            background: #263329;
            flex-shrink: 0;
        }

        .item-details {
            flex: 1;
        }

        .item-details h3 {
            color: white;
            font-size: 19px;
            margin-bottom: 9px;
        }

        .item-details p {
            color: #a5ada6;
            margin-top: 7px;
            font-size: 14px;
        }

        .item-price {
            color: #19e83d;
            font-weight: bold;
            font-size: 18px;
            white-space: nowrap;
        }

        /* TOTAL */

        .total-section {
            border-top: 1px solid #344438;
            padding-top: 20px;
            margin-top: 20px;
            text-align: right;
        }

        .total-section h2 {
            color: #19e83d;
        }

        /* BUTTON */

        .back-btn {
            display: inline-block;
            margin-top: 15px;
            padding: 12px 22px;
            background: #19e83d;
            color: #050b07;
            text-decoration: none;
            border-radius: 7px;
            font-weight: bold;
        }

        .back-btn:hover {
            background: #13c932;
        }

        .no-items {
            color: #a5ada6;
            padding: 15px 0;
        }

        /* RESPONSIVE */

        @media(max-width: 750px) {

            .navbar {
                flex-direction: column;
                gap: 18px;
            }

            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
                gap: 18px;
            }

            .order-info {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media(max-width: 500px) {

            .item-card {
                flex-direction: column;
                align-items: flex-start;
            }

            .food-image {
                width: 100%;
                height: 190px;
            }

            .order-info {
                grid-template-columns: 1fr;
            }

        }

    </style>

</head>

<body>

    <!-- NAVBAR -->

    <nav class="navbar">

        <div>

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

            <a href="<%= contextPath %>/signup.html">Sign Up</a>

            <a href="<%= contextPath %>/profileServlet"
               class="profile-circle"
               title="Profile">

                <span class="profile-avatar"></span>

            </a>

        </div>

    </nav>


    <!-- ORDER DETAILS -->

    <div class="container">

        <h1>Order Details</h1>

        <% if (order != null) { %>

            <!-- ORDER INFORMATION -->

            <div class="order-card">

                <h2>Order Information</h2>

                <div class="order-info">

                    <div>

                        <p class="info-label">Order Date</p>

                        <p class="info-value">
                            <%= order.getOrderDate() %>
                        </p>

                    </div>

                    <div>

                        <p class="info-label">Payment Status</p>

                        <p class="info-value">
                            <%= order.getStatus() == null
                                ? "Unavailable"
                                : order.getStatus() %>
                        </p>

                    </div>

                    <div>

                        <p class="info-label">Payment Method</p>

                        <p class="info-value">
                            <%= order.getPaymentType() == null
                                ? "Not Available"
                                : order.getPaymentType() %>
                        </p>

                    </div>

                </div>

            </div>


            <!-- ORDERED FOOD ITEMS -->

            <div class="order-card">

                <h2>Ordered Food Items</h2>

                <% if (orderItems == null || orderItems.isEmpty()) { %>

                    <p class="no-items">
                        No food items found for this order.
                    </p>

                <% } else { %>

                    <% for (OrderItem item : orderItems) {

                        Menu menu = menuDetails.get(item.getMenuId());

                    %>

                        <div class="item-card">

                            <% if (menu != null) { %>

                                <!-- FOOD IMAGE -->

                                <%
                                    String imagePath = menu.getImagePath();

                                    String imageUrl = "";

                                    if (imagePath != null &&
                                        !imagePath.trim().isEmpty()) {

                                        imageUrl = contextPath + "/"
                                            + (imagePath.startsWith("/")
                                                ? imagePath.substring(1)
                                                : imagePath);
                                    }
                                %>

                                <% if (!imageUrl.isEmpty()) { %>

                                    <img
                                        src="<%= imageUrl %>"
                                        alt="<%= menu.getItemName() %>"
                                        class="food-image">

                                <% } else { %>

                                    <div class="food-image"></div>

                                <% } %>

                                <!-- FOOD INFORMATION -->

                                <div class="item-details">

                                    <h3>
                                        <%= menu.getItemName() %>
                                    </h3>

                                    <p>
                                        <%= menu.getDescription() == null
                                            ? ""
                                            : menu.getDescription() %>
                                    </p>

                                    <p>
                                        Quantity:
                                        <%= item.getQuantity() %>
                                    </p>

                                </div>

                            <% } else { %>

                                <div class="item-details">

                                    <h3>
                                        Food item #<%= item.getMenuId() %>
                                    </h3>

                                    <p>
                                        Quantity:
                                        <%= item.getQuantity() %>
                                    </p>

                                    <p>
                                        Menu details are unavailable.
                                    </p>

                                </div>

                            <% } %>


                            <!-- ITEM TOTAL -->

                            <p class="item-price">

                                &#8377;<%= String.format("%.2f",
                                    item.getItemTotal()) %>

                            </p>

                        </div>

                    <% } %>

                <% } %>


                <!-- TOTAL ORDER AMOUNT -->

                <div class="total-section">

                    <p class="info-label">
                        Total Order Amount
                    </p>

                    <h2>
                        &#8377;<%= String.format("%.2f",
                            order.getTotalAmount()) %>
                    </h2>

                </div>

            </div>

        <% } %>


        <a href="<%= contextPath %>/myOrders" class="back-btn">
            Back to My Orders
        </a>

    </div>

</body>
</html>
