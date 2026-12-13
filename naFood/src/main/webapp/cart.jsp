<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>

<% String contextPath = request.getContextPath(); %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>manaFood. | My Cart</title>

    <style>
        :root {
            --primary: #f15a24;
            --primary-dark: #d94816;
            --ink: #202124;
            --muted: #777b83;
            --line: #eceef1;
            --page: #f5f4f2;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Inter, "Segoe UI", Arial, sans-serif;
        }

        body {
            background: var(--page);
            color: var(--ink);
            min-height: 100vh;
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        /* NAVBAR */
        .topbar {
            position: sticky;
            top: 0;
            z-index: 10;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            padding: 15px max(5vw, 22px);
            background: rgba(255, 255, 255, .97);
            border-bottom: 1px solid var(--line);
            backdrop-filter: blur(12px);
        }

        .brand-section {
            display: flex;
            flex-direction: column;
            gap: 3px;
        }

        .brand {
            font-size: 25px;
            font-weight: 850;
            letter-spacing: -1px;
            color: var(--ink);
        }

        .brand span {
            color: var(--primary);
        }

        .location {
            color: var(--muted);
            font-size: 13px;
        }

        .top-actions {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .top-link {
            padding: 10px 14px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 650;
            transition: .3s;
            white-space: nowrap;
        }

        .top-link:hover,
        .top-link.active {
            background: #fff1eb;
            color: var(--primary-dark);
        }

        .signup-nav {
            padding: 10px 17px;
            border-radius: 10px;
            background: var(--primary);
            color: white;
            font-size: 14px;
            font-weight: 750;
            transition: .3s;
            white-space: nowrap;
        }

        .signup-nav:hover {
            background: var(--primary-dark);
        }

        /* ROUND PROFILE ICON */
        .profile-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 48px;
            height: 48px;
            padding: 0;
            border-radius: 50%;
            background: #fff1eb;
            border: 1px solid #ffd5c5;
            color: #5b347e;
            font-size: 21px;
            flex-shrink: 0;
            transition: .3s;
        }

        .profile-link:hover {
            background: #ffe2d4;
            border-color: var(--primary);
        }

        /* CART CONTAINER */
        .cart-container {
            width: 90%;
            max-width: 1120px;
            margin: 45px auto;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .page-title {
            font-size: 32px;
            font-weight: 850;
            letter-spacing: -.8px;
            color: var(--ink);
            margin-bottom: 8px;
        }

        .page-subtitle {
            color: var(--muted);
            font-size: 14px;
        }

        /* CART LAYOUT */
        .cart-layout {
            display: grid;
            grid-template-columns: 1.8fr 1fr;
            gap: 25px;
            align-items: start;
        }

        .cart-items {
            background: white;
            padding: 28px;
            border-radius: 20px;
            box-shadow: 0 10px 35px rgba(0, 0, 0, .045);
        }

        .section-title {
            font-size: 21px;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .section-subtitle {
            color: var(--muted);
            font-size: 13px;
            margin-bottom: 15px;
        }

        /* INDIVIDUAL CART ITEM */
        .cart-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 24px 0;
            border-bottom: 1px solid var(--line);
            gap: 20px;
        }

        .item-details {
            flex: 1;
        }

        .item-details h3 {
            font-size: 17px;
            font-weight: 750;
            margin-bottom: 10px;
            color: var(--ink);
        }

        .item-price {
            color: var(--muted);
            font-size: 14px;
        }

        .item-subtotal {
            font-weight: 750;
            color: var(--primary-dark);
            margin-top: 10px;
            font-size: 14px;
        }

        /* QUANTITY CONTROLS */
        .item-controls {
            text-align: right;
            min-width: 145px;
        }

        .quantity-label {
            font-size: 13px;
            color: var(--muted);
            margin-bottom: 10px;
        }

        .quantity-control {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 12px;
            margin-bottom: 13px;
        }

        .quantity-control form {
            display: inline;
        }

        .quantity-control button {
            width: 34px;
            height: 34px;
            border: none;
            border-radius: 9px;
            background: var(--primary);
            color: white;
            font-size: 20px;
            font-weight: 600;
            cursor: pointer;
            transition: .2s;
        }

        .quantity-control button:hover {
            background: var(--primary-dark);
            transform: scale(1.05);
        }

        .quantity-control span {
            font-size: 16px;
            font-weight: 800;
            min-width: 18px;
            text-align: center;
        }

        /* REMOVE BUTTON */
        .remove-btn {
            border: none;
            background: transparent;
            color: #e53935;
            cursor: pointer;
            font-size: 13px;
            font-weight: 750;
        }

        .remove-btn:hover {
            text-decoration: underline;
        }

        /* ADD MORE ITEMS */
        .add-more {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-top: 25px;
            padding: 12px 20px;
            background: #fff1eb;
            color: var(--primary-dark);
            border: 1px solid #ffe0d3;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 750;
            transition: .3s;
        }

        .add-more:hover {
            background: var(--primary);
            color: white;
        }

        /* ORDER SUMMARY */
        .summary {
            background: white;
            padding: 28px;
            border-radius: 20px;
            height: fit-content;
            box-shadow: 0 10px 35px rgba(0, 0, 0, .045);
        }

        .summary h2 {
            font-size: 21px;
            font-weight: 800;
            margin-bottom: 25px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            font-size: 14px;
            color: #555;
        }

        .summary-row span:last-child {
            font-weight: 700;
            color: var(--ink);
        }

        .total-row {
            border-top: 1px solid var(--line);
            padding-top: 20px;
            margin-top: 10px;
            font-size: 18px;
            font-weight: 850;
        }

        .total-row span {
            color: var(--ink);
        }

        .total-row span:last-child {
            color: var(--primary-dark);
        }

        /* PAYMENT BUTTON */
        .pay-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            padding: 15px;
            margin-top: 25px;
            border: none;
            border-radius: 30px;
            background: var(--primary);
            color: white;
            font-size: 14px;
            font-weight: 800;
            text-align: center;
            cursor: pointer;
            transition: .3s;
        }

        .pay-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }

        /* EMPTY CART */
        .empty-cart {
            background: white;
            text-align: center;
            padding: 75px 25px;
            border-radius: 20px;
            box-shadow: 0 10px 35px rgba(0, 0, 0, .045);
        }

        .empty-icon {
            font-size: 55px;
            margin-bottom: 20px;
        }

        .empty-cart h2 {
            font-size: 24px;
            font-weight: 850;
            margin-bottom: 12px;
        }

        .empty-cart p {
            color: var(--muted);
            font-size: 14px;
            margin-bottom: 20px;
        }

        /* RESPONSIVE DESIGN */
        @media (max-width: 900px) {
            .cart-layout {
                grid-template-columns: 1fr;
            }

            .summary {
                width: 100%;
            }
        }

        @media (max-width: 600px) {
            .topbar {
                gap: 8px;
                padding: 13px 15px;
            }

            .brand {
                font-size: 22px;
            }

            .location {
                font-size: 10px;
            }

            .top-actions {
                gap: 4px;
            }

            .top-link {
                padding: 8px 6px;
                font-size: 12px;
            }

            .signup-nav {
                padding: 9px 10px;
                font-size: 12px;
            }

            .profile-link {
                width: 36px;
                height: 36px;
                font-size: 17px;
            }

            .cart-container {
                width: 94%;
                margin: 28px auto;
            }

            .page-title {
                font-size: 27px;
            }

            .cart-items,
            .summary {
                padding: 22px;
                border-radius: 16px;
            }

            .cart-item {
                align-items: flex-start;
            }
        }

        @media (max-width: 450px) {
            .cart-item {
                flex-direction: column;
                gap: 18px;
            }

            .item-controls {
                text-align: left;
                width: 100%;
            }

            .quantity-control {
                justify-content: flex-start;
            }

            .page-title {
                font-size: 25px;
            }
        }
        
/* DARK GREEN COLOR THEME — colors only */
:root {
    --primary: #20f51b;
    --primary-dark: #16c914;
    --ink: #e8f0e8;
    --muted: #9aa69b;
    --line: #26352a;
    --page: #050b07;
}

/* Page */
body {
    background: #050b07;
    color: #e8f0e8;
}

/* Navbar */
.topbar {
    background: rgba(5, 11, 7, .97);
    border-bottom-color: #26352a;
}

.brand {
    color: #e8f0e8;
}

.brand span {
    color: #20f51b;
}

.location {
    color: #9aa69b;
}

.top-link:hover,
.top-link.active {
    background: #142719;
    color: #20f51b;
}

.signup-nav {
    background: #20f51b;
    color: #061006;
}

.signup-nav:hover {
    background: #16c914;
}

.profile-link {
    background: #142719;
    border-color: #28532b;
    color: #20f51b;
}

.profile-link:hover {
    background: #1b3520;
    border-color: #20f51b;
}

/* Page heading */
.page-title {
    color: #e8f0e8;
}

.page-subtitle {
    color: #9aa69b;
}

/* Cart and summary panels */
.cart-items,
.summary,
.empty-cart {
    background: #111a13;
    box-shadow: 0 10px 35px rgba(0, 0, 0, .35);
}

.section-title,
.summary h2,
.empty-cart h2 {
    color: #e8f0e8;
}

.section-subtitle,
.item-price,
.quantity-label,
.summary-row {
    color: #9aa69b;
}

/* Cart items */
.cart-item {
    border-bottom-color: #29372c;
}

.item-details h3 {
    color: #e8f0e8;
}

.item-subtotal {
    color: #65e875;
}

/* Quantity controls */
.quantity-control button {
    background: #20f51b;
    color: #061006;
}

.quantity-control button:hover {
    background: #16c914;
}

/* Remove item */
.remove-btn {
    color: #ff7770;
}

/* Add more items */
.add-more {
    background: #142719;
    color: #65e875;
    border-color: #2a4b2e;
}

.add-more:hover {
    background: #20f51b;
    color: #061006;
}

/* Order summary */
.summary-row span:last-child {
    color: #e8f0e8;
}

.total-row {
    border-top-color: #29372c;
}

.total-row span {
    color: #e8f0e8;
}

.total-row span:last-child {
    color: #65e875;
}

/* Proceed to Pay */
.pay-btn {
    background: #20f51b;
    color: #061006;
}

.pay-btn:hover {
    background: #16c914;
}

/* Empty cart */
.empty-cart p {
    color: #9aa69b;
}
    </style>
</head>

<body>
    <!-- NAVBAR -->
    <header class="topbar">
        <div class="brand-section">
            <a class="brand" href="<%= contextPath %>/callHome">
                mana<span>Food.</span>
            </a>

            <div class="location">
                ⌖ Delivering deliciousness to your doorstep
            </div>
        </div>

        <nav class="top-actions" aria-label="Main navigation">
            <a class="top-link" href="<%= contextPath %>/callHome">Home</a>

            <a class="top-link" href="<%= contextPath %>/location.jsp">⌖ Location</a>

            <a class="top-link active" href="<%= contextPath %>/cart.jsp">🛒 Cart</a>

            <a class="top-link" href="<%= contextPath %>/login.html">Login</a>

            <a class="signup-nav" href="<%= contextPath %>/signup.html">Sign Up</a>

            <a class="profile-link"
               href="<%= contextPath %>/profile.jsp"
               title="Profile"
               aria-label="Profile">👤</a>
        </nav>
    </header>

    <!-- CART PAGE -->
    <main class="cart-container">
        <div class="page-heading">
            <h1 class="page-title">My Cart</h1>
            <p class="page-subtitle">
                Review your items and get ready to enjoy your food.
            </p>
        </div>

        <%
            Cart cart = (Cart) session.getAttribute("cart");

            double totalPrice = 0.0;
            int totalItems = 0;
            int restaurantId = 0;

            HashMap<Integer, CartItem> cartItems = null;

            if (cart != null) {
                cartItems = cart.getItem();

                if (cartItems != null && !cartItems.isEmpty()) {
                    for (CartItem item : cartItems.values()) {
                        totalPrice += item.getPrice() * item.getQuantity();
                        totalItems += item.getQuantity();
                        restaurantId = item.getRestaurantId();
                    }
                }
            }

            boolean isCartEmpty = (cartItems == null || cartItems.isEmpty());
        %>

        <% if (isCartEmpty) { %>
            <!-- EMPTY CART -->
            <div class="empty-cart">
                <div class="empty-icon">🛒</div>
                <h2>Your Cart is Empty!</h2>
                <p>Add some delicious items to your cart.</p>
                <a href="<%= contextPath %>/callHome" class="add-more">
                    Explore Restaurants
                </a>
            </div>
        <% } else { %>
            <!-- CART CONTENT -->
            <div class="cart-layout">
                <!-- CART ITEMS SECTION -->
                <section class="cart-items">
                    <h2 class="section-title">Your Items</h2>
                    <p class="section-subtitle">
                        You have <%= totalItems %> item(s) in your cart.
                    </p>

                    <% for (CartItem item : cartItems.values()) { %>
                        <div class="cart-item">
                            <!-- ITEM DETAILS -->
                            <div class="item-details">
                                <h3><%= item.getItemName() %></h3>

                                <p class="item-price">
                                    Price: ₹<%= String.format("%.2f", item.getPrice()) %>
                                </p>

                                <p class="item-subtotal">
                                    Subtotal: ₹<%= String.format("%.2f",
                                        item.getPrice() * item.getQuantity()) %>
                                </p>
                            </div>

                            <!-- ITEM CONTROLS -->
                            <div class="item-controls">
                                <p class="quantity-label">Quantity</p>

                                <div class="quantity-control">
                                    <!-- DECREASE QUANTITY -->
                                    <form action="<%= contextPath %>/cartServlet" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                        <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                                        <input type="hidden" name="quantity" value="-1">
                                        <button type="submit">−</button>
                                    </form>

                                    <!-- CURRENT QUANTITY -->
                                    <span><%= item.getQuantity() %></span>

                                    <!-- INCREASE QUANTITY -->
                                    <form action="<%= contextPath %>/cartServlet" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                        <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit">+</button>
                                    </form>
                                </div>

                                <!-- REMOVE ITEM -->
                                <form action="<%= contextPath %>/cartServlet" method="post">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                                    <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                                    <button type="submit" class="remove-btn">Remove</button>
                                </form>
                            </div>
                        </div>
                    <% } %>

                    <!-- ADD MORE ITEMS -->
                    <a href="<%= contextPath %>/callMenu?restaurantId=<%= restaurantId %>"
                       class="add-more">
                        + Add More Items
                    </a>
                </section>

                <!-- ORDER SUMMARY -->
                <aside class="summary">
                    <h2>Order Summary</h2>

                    <div class="summary-row">
                        <span>Total Items</span>
                        <span><%= totalItems %></span>
                    </div>

                    <div class="summary-row">
                        <span>Subtotal</span>
                        <span>₹<%= String.format("%.2f", totalPrice) %></span>
                    </div>

                    <div class="summary-row total-row">
                        <span>Total Price</span>
                        <span>₹<%= String.format("%.2f", totalPrice) %></span>
                    </div>

                    <a href="<%= contextPath %>/checkout.jsp" class="pay-btn">
                        Proceed to Pay
                    </a>
                </aside>
            </div>
        <% } %>
    </main>
</body>
</html>
