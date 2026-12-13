
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.HashMap" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>

<%
    String contextPath = request.getContextPath();

    Cart cart = (Cart) session.getAttribute("cart");

    HashMap<Integer, CartItem> items = null;

    if (cart != null) {
        items = cart.getItem();
    }

    double subtotal = 0.0;

    if (items != null) {
        for (CartItem item : items.values()) {
            subtotal += item.getPrice() * item.getQuantity();
        }
    }

    double gst = subtotal * 0.05;
    double deliveryCharge = subtotal > 0 ? 40.00 : 0.00;
    double grandTotal = subtotal + gst + deliveryCharge;
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>manaFood. | Checkout</title>

    <style>
        :root {
            --bg: #070d08;
            --panel: #101a12;
            --panel-soft: #142017;
            --green: #39ff14;
            --green-soft: #75d86a;
            --text: #f2f5f2;
            --muted: #a1aaa1;
            --line: #29372b;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Inter, "Segoe UI", Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            color: var(--text);
            background:
                linear-gradient(rgba(7, 13, 8, .93), rgba(7, 13, 8, .96)),
                repeating-linear-gradient(
                    0deg,
                    transparent 0 72px,
                    #1b2b1d 73px 74px
                ),
                repeating-linear-gradient(
                    90deg,
                    transparent 0 72px,
                    #1b2b1d 73px 74px
                );
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        /* NAVBAR */

        .navbar {
            min-height: 82px;
            position: sticky;
            top: 0;
            z-index: 10;
            background: rgba(7, 13, 8, .97);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            padding: 14px 4%;
            border-bottom: 1px solid #253127;
        }

        .brand-section {
            display: flex;
            flex-direction: column;
            gap: 3px;
            flex-shrink: 0;
        }

        .logo {
            font-size: 25px;
            font-weight: 850;
            letter-spacing: -1px;
            color: var(--text);
        }

        .logo span {
            color: var(--green);
            text-shadow: 0 0 12px rgba(57, 255, 20, .25);
        }

        .logo-tagline {
            font-size: 12px;
            color: var(--muted);
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 25px;
        }

        .nav-links a {
            color: var(--text);
            font-size: 14px;
            white-space: nowrap;
            transition: color .2s;
        }

        .nav-links a:hover {
            color: var(--green);
        }

        .signup-nav {
            padding: 10px 17px;
            border-radius: 10px;
            background: var(--green);
            color: #071006 !important;
            font-weight: 750;
            box-shadow: 0 0 15px rgba(57, 255, 20, .2);
        }

        .signup-nav:hover {
            background: #6aff4b;
        }

        /* PAGE */

        .checkout-container {
            max-width: 1250px;
            margin: 45px auto;
            padding: 0 20px;
        }

        .page-heading {
            margin-bottom: 30px;
        }

        .page-heading h1 {
            font-size: 34px;
            font-weight: 800;
            margin-bottom: 10px;
            letter-spacing: -.8px;
        }

        .page-heading p {
            color: var(--muted);
            font-size: 15px;
        }

        .checkout-layout {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 30px;
            align-items: start;
        }

        .left-section,
        .right-section {
            background: rgba(16, 26, 18, .96);
            border: 1px solid var(--line);
            border-radius: 13px;
            padding: 27px;
            box-shadow: 0 12px 35px rgba(0, 0, 0, .25);
        }

        .section-title {
            font-size: 21px;
            font-weight: 750;
            margin-bottom: 23px;
        }

        /* DELIVERY FORM */

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 9px;
            color: var(--text);
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #2b3b2e;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            background: #172319;
            color: var(--text);
            transition: border-color .2s, box-shadow .2s;
        }

        .form-group input::placeholder,
        .form-group textarea::placeholder {
            color: #879187;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            border-color: var(--green);
            box-shadow: 0 0 0 3px rgba(57, 255, 20, .09);
        }

        .form-group textarea {
            height: 90px;
            resize: vertical;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        /* PAYMENT */

        .payment-section {
            margin-top: 30px;
        }

        .payment-option {
            border: 1px solid var(--line);
            background: #121d14;
            padding: 16px;
            border-radius: 9px;
            margin-bottom: 13px;
        }

        .payment-option label {
            display: flex;
            align-items: center;
            gap: 12px;
            cursor: pointer;
            font-weight: 600;
            color: var(--text);
        }

        .payment-option input {
            accent-color: var(--green);
        }

        .payment-description {
            margin: 9px 0 0 29px;
            font-size: 13px;
            color: var(--muted);
        }

        /* ORDER SUMMARY */

        .summary-item,
        .price-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 17px;
            font-size: 14px;
            color: var(--muted);
        }

        .item-name {
            flex: 1;
            color: var(--text);
        }

        .item-price {
            white-space: nowrap;
            color: var(--text);
        }

        .summary-divider {
            border: none;
            border-top: 1px solid var(--line);
            margin: 20px 0;
        }

        .price-row.total {
            font-size: 21px;
            font-weight: 800;
            color: var(--text);
            margin-top: 22px;
        }

        .price-row.total span:last-child {
            color: var(--green-soft);
        }

        .delivery-info {
            background: #142319;
            border: 1px solid #263a29;
            padding: 13px;
            border-radius: 8px;
            color: var(--green-soft);
            font-size: 13px;
            margin: 22px 0;
        }

        .delivery-info p {
            color: var(--muted);
        }

        /* PLACE ORDER */

        .place-order-btn {
            display: block;
            width: 100%;
            padding: 15px;
            border-radius: 8px;
            background: var(--green);
            color: #071006;
            font-size: 16px;
            font-weight: 800;
            text-align: center;
            cursor: pointer;
            box-shadow: 0 0 18px rgba(57, 255, 20, .22);
            transition: .2s;
        }

        .place-order-btn:hover {
            background: #6aff4b;
            transform: translateY(-2px);
            box-shadow: 0 0 25px rgba(57, 255, 20, .32);
        }

        .secure-text {
            text-align: center;
            font-size: 12px;
            color: var(--muted);
            margin-top: 14px;
        }

        /* EMPTY CART AND FOOTER */

        .empty-cart {
            text-align: center;
            padding: 35px 10px;
        }

        .empty-cart a {
            display: inline-block;
            margin-top: 15px;
            color: var(--green-soft);
        }

        .footer {
            text-align: center;
            padding: 25px;
            margin-top: 40px;
            color: var(--muted);
            font-size: 13px;
        }

        /* RESPONSIVE */

        @media (max-width: 850px) {
            .checkout-layout {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 14px 4%;
                gap: 12px;
                align-items: flex-start;
            }

            .logo {
                font-size: 22px;
            }

            .logo-tagline {
                font-size: 10px;
            }

            .nav-links {
                gap: 12px;
                flex-wrap: wrap;
                justify-content: flex-end;
            }

            .nav-links a {
                font-size: 12px;
            }

            .signup-nav {
                padding: 8px 10px;
            }

            .checkout-container {
                margin: 28px auto;
                padding: 0 12px;
            }

            .left-section,
            .right-section {
                padding: 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .page-heading h1 {
                font-size: 28px;
            }
        }
    </style>
</head>

<body>

<header class="navbar">

    <div class="brand-section">

        <a href="<%= contextPath %>/callHome" class="logo">
            mana<span>Food.</span>
        </a>

        <div class="logo-tagline">
            Delivering deliciousness to your doorstep
        </div>

    </div>

    <nav class="nav-links" aria-label="Main navigation">

        <a href="<%= contextPath %>/callHome">Home</a>

        <a href="<%= contextPath %>/location.jsp">⌖ Location</a>

        <a href="<%= contextPath %>/cart.jsp">🛒 Cart</a>

        <a href="<%= contextPath %>/login.html">Login</a>

        <a href="<%= contextPath %>/signup.html"
           class="signup-nav">Sign Up</a>

    </nav>

</header>


<main class="checkout-container">

    <div class="page-heading">

        <h1>Checkout</h1>

        <p>
            Complete your delivery and payment details to place your order.
        </p>

    </div>


    <% if (items == null || items.isEmpty()) { %>

        <div class="left-section empty-cart">

            <h2>Your cart is empty!</h2>

            <p>
                Please add some delicious food before checkout.
            </p>

            <a href="<%= contextPath %>/callHome">
                Explore Restaurants
            </a>

        </div>

    <% } else { %>


    <form action="<%= contextPath %>/checkoutServlet"
          method="post"
          id="checkoutForm">

        <div class="checkout-layout">


            <!-- DELIVERY DETAILS -->

            <section class="left-section">

                <h2 class="section-title">
                    Delivery Details
                </h2>


                <div class="form-group">

                    <label for="customerName">
                        Full Name *
                    </label>

                    <input type="text"
                           id="customerName"
                           name="customerName"
                           placeholder="Enter your full name"
                           minlength="3"
                           maxlength="60"
                           required>

                </div>


                <div class="form-group">

                    <label for="phone">
                        Phone Number *
                    </label>

                    <input type="tel"
                           id="phone"
                           name="phone"
                           placeholder="Enter 10 digit mobile number"
                           pattern="[6-9][0-9]{9}"
                           maxlength="10"
                           required>

                </div>


                <div class="form-group">

                    <label for="address">
                        Full Address *
                    </label>

                    <textarea id="address"
                              name="address"
                              placeholder="House number, street, area..."
                              minlength="5"
                              required></textarea>

                </div>


                <div class="form-group">

                    <label for="landmark">
                        Landmark *
                    </label>

                    <input type="text"
                           id="landmark"
                           name="landmark"
                           placeholder="Near bus stop, school, etc."
                           required>

                </div>


                <div class="form-row">

                    <div class="form-group">

                        <label for="pincode">
                            Pincode *
                        </label>

                        <input type="text"
                               id="pincode"
                               name="pincode"
                               placeholder="6 digit pincode"
                               pattern="[0-9]{6}"
                               maxlength="6"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="city">
                            City *
                        </label>

                        <input type="text"
                               id="city"
                               name="city"
                               placeholder="Enter your city"
                               required>

                    </div>

                </div>


                <hr class="summary-divider">


                <!-- PAYMENT SECTION -->

                <div class="payment-section">

                    <h2 class="section-title">
                        Select Payment Method
                    </h2>


                    <!-- ONLINE PAYMENT -->

                    <div class="payment-option">

                        <label>

                            <input type="radio"
                                   name="paymentMethod"
                                   value="Online"
                                   required>

                            Online Payment

                        </label>

                        <p class="payment-description">
                            Pay online for your order.
                        </p>

                    </div>


                    <!-- CASH ON DELIVERY -->

                    <div class="payment-option">

                        <label>

                            <input type="radio"
                                   name="paymentMethod"
                                   value="cash">

                            Cash on Delivery

                        </label>

                        <p class="payment-description">
                            Pay with cash when your order arrives.
                        </p>

                    </div>

                </div>

            </section>


            <!-- ORDER SUMMARY -->

            <aside class="right-section">

                <h2 class="section-title">
                    Order Summary
                </h2>


                <% for (CartItem item : items.values()) {

                    double itemTotal =
                            item.getPrice() * item.getQuantity();

                %>

                    <div class="summary-item">

                        <span class="item-name">

                            <%= item.getItemName() %>

                            × <%= item.getQuantity() %>

                        </span>

                        <span class="item-price">

                            ₹<%= String.format("%.2f", itemTotal) %>

                        </span>

                    </div>

                <% } %>


                <hr class="summary-divider">


                <div class="price-row">

                    <span>Subtotal</span>

                    <span>
                        ₹<%= String.format("%.2f", subtotal) %>
                    </span>

                </div>


                <div class="price-row">

                    <span>GST (5%)</span>

                    <span>
                        ₹<%= String.format("%.2f", gst) %>
                    </span>

                </div>


                <div class="price-row">

                    <span>Delivery Charge</span>

                    <span>
                        ₹<%= String.format("%.2f", deliveryCharge) %>
                    </span>

                </div>


                <hr class="summary-divider">


                <div class="price-row total">

                    <span>Grand Total</span>

                    <span>
                        ₹<%= String.format("%.2f", grandTotal) %>
                    </span>

                </div>


                <div class="delivery-info">

                    <strong>Delivery Information</strong>

                    <p style="margin-top: 6px;">
                        Your delicious food will be delivered to your
                        selected address.
                    </p>

                </div>


                <a href="#"
                   class="place-order-btn"
                   onclick="document.getElementById('checkoutForm').requestSubmit(); return false;">

                    Place Order

                </a>


                <p class="secure-text">
                    🔒 Your order details are submitted securely.
                </p>

            </aside>

        </div>

    </form>

    <% } %>

</main>


<footer class="footer">

    © 2026 manaFood. All Rights Reserved.

</footer>

</body>
</html>
