
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Menu"%>
<%@ page import="com.tap.model.Cart"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);

String contextPath = request.getContextPath();

List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");

Cart cart = (Cart) session.getAttribute("cart");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>manaFood. | Menu</title>

<style>

/* GLOBAL */

:root {
    --primary: #20f51b;
    --primary-dark: #16c914;
    --ink: #e8f0e8;
    --muted: #9aa69b;
    --line: #26352a;
    --green: #20e64a;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #050b07;
    color: #e8f0e8;
    font-family: Inter, "Segoe UI", Arial, sans-serif;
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
    background: rgba(5, 11, 7, .97);
    border-bottom: 1px solid #26352a;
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
}

.brand span {
    color: #20f51b;
}

.location {
    color: #9aa69b;
    font-size: 13px;
    margin-top: 3px;
}

.top-actions {
    display: flex;
    align-items: center;
    gap: 12px;
}

.top-link {
    font-size: 14px;
    font-weight: 650;
    padding: 10px 14px;
    border-radius: 10px;
}

.top-link:hover {
    background: #142719;
    color: #20f51b;
}

.profile-link {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 42px;
    height: 42px;
    padding: 0;
    border: 1px solid #28532b;
    border-radius: 50%;
    background: #142719;
    color: #20f51b;
    font-size: 20px;
    line-height: 1;
    flex: 0 0 42px;
}

.profile-link:hover {
    background: #1b3520;
    border-color: #20f51b;
}

.signup-btn {
    display: inline-flex;
    padding: 10px 17px;
    border-radius: 10px;
    background: #20f51b;
    color: #061006;
    font-size: 14px;
    font-weight: 750;
}

.signup-btn:hover {
    background: #16c914;
}

/* HERO */

.page-hero {
    padding: 42px max(5vw, 22px);
    background: linear-gradient(115deg, #050b07 0%, #08120a 55%, #050b07 100%);
}

.hero-inner,
.container {
    max-width: 1180px;
    margin: auto;
}

.eyebrow {
    display: inline-block;
    padding: 7px 11px;
    border-radius: 30px;
    background: #142719;
    color: #a9f5a5;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: .5px;
    text-transform: uppercase;
}

.page-hero h1 {
    max-width: 750px;
    margin: 15px 0 10px;
    font-size: clamp(32px, 5vw, 48px);
    line-height: 1.1;
    letter-spacing: -1.5px;
    color: #e8f0e8;
}

.page-hero p {
    color: #9aa69b;
    font-size: 16px;
    margin: 0;
}

/* MAIN */

.container {
    padding: 32px 22px 60px;
}

.section-heading {
    display: flex;
    align-items: end;
    justify-content: space-between;
    gap: 15px;
    margin-bottom: 18px;
}

.section-heading h2 {
    margin: 0;
    font-size: 24px;
    letter-spacing: -.5px;
}

.subheading {
    margin: 6px 0 0;
    color: #9aa69b;
    font-size: 13px;
}

/* SEARCH */

.menu-toolbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 14px;
    flex-wrap: wrap;
    margin: 22px 0;
}

.search-wrap {
    display: flex;
    width: min(100%, 560px);
    min-height: 48px;
    background: #0e180f;
    border: 1px solid #2a3d2c;
    border-radius: 12px;
    padding: 5px 14px;
    box-shadow: 0 7px 20px rgba(0, 0, 0, .25);
}

.search-wrap span {
    align-self: center;
    padding-right: 10px;
    font-size: 20px;
}

.search-wrap input {
    flex: 1;
    min-width: 0;
    border: 0;
    outline: 0;
    font-size: 14px;
    background: transparent;
    color: #e8f0e8;
}

.search-wrap input::placeholder {
    color: #8c998e;
}

/* MENU GRID */

.menu-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 22px;
}

.menu-card {
    overflow: hidden;
    background: #111a13;
    border: 1px solid #29372c;
    border-radius: 17px;
    transition: transform .2s ease, box-shadow .2s ease;
}

.menu-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 14px 30px rgba(0, 0, 0, .35);
}

/* IMAGE */

.image-wrap {
    height: 190px;
    position: relative;
    background: #172219;
    overflow: hidden;
}

.menu-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
}

.unavailable-pill,
.available-pill {
    position: absolute;
    top: 12px;
    border-radius: 7px;
    padding: 7px 10px;
    font-size: 11px;
    font-weight: 800;
}

.unavailable-pill {
    left: 12px;
    background: #29332b;
    color: #e8f0e8;
}

.available-pill {
    right: 12px;
    background: #142719;
    color: #65e875;
}

/* CARD BODY */

.card-body {
    padding: 16px 16px 17px;
}

.name-row {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 10px;
}

.item-name {
    margin: 0;
    font-size: 18px;
    line-height: 1.3;
    font-weight: 800;
    color: #e8f0e8;
}

/* PRICE */

.price-section {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 8px;
    flex-shrink: 0;
    min-width: 125px;
}

.price {
    color: #65e875;
    font-size: 16px;
    font-weight: 850;
    white-space: nowrap;
}

/* ADD ITEM BUTTON */

.add-item-btn {
    display: block;
    width: 105px;
    height: 36px;
    padding: 8px 12px;
    border: 1px solid #20f51b;
    border-radius: 7px;
    background: #20f51b;
    color: #061006;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    transition: all .2s ease;
}

.add-item-btn:hover {
    background: #16c914;
    color: #061006;
}

/* ITEM ALREADY IN CART */

.add-item-btn.added {
    background: #087a2d !important;
    border-color: #087a2d !important;
    color: #ffffff !important;
}

.add-item-btn.added:hover {
    background: #087a2d !important;
    border-color: #087a2d !important;
    color: #ffffff !important;
}

.add-item-btn:disabled {
    border-color: #344237;
    background: #29332b;
    color: #9aa69b;
    cursor: not-allowed;
    opacity: .6;
}

/* DESCRIPTION */

.description {
    color: #9aa69b;
    font-size: 13px;
    line-height: 1.55;
    margin: 10px 0 14px;
    min-height: 40px;
}

/* CARD FOOTER */

.card-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    border-top: 1px dashed #29372c;
    padding-top: 12px;
    color: #9aa69b;
    font-size: 12px;
}

.availability {
    font-weight: 800;
}

.availability.yes {
    color: #65e875;
}

.availability.no {
    color: #ff7770;
}

/* EMPTY STATE */

.empty-state {
    display: none;
    padding: 45px 20px;
    text-align: center;
    background: #111a13;
    border: 1px dashed #344237;
    border-radius: 15px;
    color: #9aa69b;
}

.empty-state strong {
    display: block;
    font-size: 18px;
    margin-bottom: 7px;
    color: #e8f0e8;
}

/* FOOTER */

.footer {
    text-align: center;
    color: #7f8b81;
    font-size: 12px;
    padding: 22px;
}

/* RESPONSIVE */

@media (max-width: 900px) {
    .menu-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }
}

@media (max-width: 600px) {
    .topbar {
        padding: 13px 16px;
        gap: 8px;
    }

    .brand {
        font-size: 22px;
    }

    .location {
        font-size: 11px;
    }

    .top-actions {
        gap: 3px;
    }

    .top-link {
        padding: 8px 6px;
        font-size: 12px;
    }

    .signup-btn {
        padding: 9px 10px;
        font-size: 12px;
    }

    .page-hero {
        padding: 32px 20px;
    }

    .container {
        padding: 25px 17px 45px;
    }

    .menu-grid {
        grid-template-columns: 1fr;
        gap: 16px;
    }

    .image-wrap {
        height: 210px;
    }

    .menu-toolbar {
        align-items: stretch;
    }

    .search-wrap {
        width: 100%;
    }
}

</style>
</head>

<body>

<!-- NAVBAR -->

<header class="topbar">

    <div class="brand-section">

        <a class="brand" href="<%=contextPath%>/callHome">
            mana<span>Food.</span>
        </a>

        <div class="location">
            ⌖ Delivering deliciousness to your doorstep
        </div>

    </div>

    <nav class="top-actions" aria-label="Main navigation">

        <a class="top-link" href="<%=contextPath%>/callHome">Home</a>

        <a class="top-link" href="<%=contextPath%>/location.jsp">⌖ Location</a>

        <a class="top-link" href="<%=contextPath%>/cart.jsp">🛒 Cart</a>

        <a class="top-link" href="<%=contextPath%>/login.html">Login</a>

        <a class="signup-btn" href="<%=contextPath%>/signup.html">Sign Up</a>

        <a class="profile-link"
           href="<%=contextPath%>/profile.jsp"
           title="Profile"
           aria-label="Profile">👤</a>

    </nav>

</header>

<!-- HERO -->

<section class="page-hero">

    <div class="hero-inner">

        <span class="eyebrow">Freshly prepared for you</span>

        <h1>Explore the menu</h1>

        <p>
            Choose your favourite dishes and discover something delicious.
        </p>

    </div>

</section>

<!-- MAIN CONTENT -->

<main class="container">

    <section>

        <div class="section-heading">

            <div>

                <h2>Our Menu</h2>

                <p class="subheading">
                    Explore delicious dishes from our restaurants.
                </p>

            </div>

        </div>

        <!-- SEARCH -->

        <div class="menu-toolbar">

            <div class="search-wrap">

                <span>⌕</span>

                <input type="search"
                       id="menuSearch"
                       placeholder="Search menu item or description..."
                       aria-label="Search menu items">

            </div>

        </div>

        <!-- MENU CARDS -->

        <div class="menu-grid" id="menuGrid">

            <%
            if (menuList != null && !menuList.isEmpty()) {

                for (Menu menu : menuList) {

                    int menuId = menu.getMenuId();

                    int restaurantId = menu.getMenu_Restaurant_Id();

                    boolean alreadyAdded = cart != null
                            && cart.getItem() != null
                            && cart.getItem().containsKey(menuId);
            %>

            <article class="menu-card"
                     data-name="<%=menu.getItemName()%>"
                     data-description="<%=menu.getDescription()%>"
                     data-available="<%=menu.isAvailable()%>">

                <!-- IMAGE -->

                <div class="image-wrap">

                    <img class="menu-image"
                         src="<%=contextPath + "/" + menu.getImagePath()%>"
                         alt="<%=menu.getItemName()%>"
                         onerror="this.onerror=null;this.src='https://placehold.co/800x500/f4e8df/9a5b3e?text=Food+Item';">

                    <%
                    if (!menu.isAvailable()) {
                    %>

                    <span class="unavailable-pill">
                        Currently unavailable
                    </span>

                    <%
                    } else {
                    %>

                    <span class="available-pill">
                        Available
                    </span>

                    <%
                    }
                    %>

                </div>

                <!-- CARD BODY -->

                <div class="card-body">

                    <div class="name-row">

                        <h3 class="item-name">
                            <%=menu.getItemName()%>
                        </h3>

                        <div class="price-section">

                            <span class="price">
                                ₹<%=String.format("%.2f", menu.getPrice())%>
                            </span>

                            <%
                            if (menu.isAvailable()) {
                            %>

                            <!-- ADD ITEM FORM -->

                            <form action="<%=contextPath%>/cartServlet"
                                  method="post">

                                <input type="hidden"
                                       name="action"
                                       value="add">

                                <input type="hidden"
                                       name="menuId"
                                       value="<%=menuId%>">

                                <input type="hidden"
                                       name="restaurantId"
                                       value="<%=restaurantId%>">

                                <input type="hidden"
                                       name="quantity"
                                       value="1">

                                <button type="submit"
                                        class="add-item-btn <%=alreadyAdded ? "added" : ""%>">

                                    <%=alreadyAdded ? "Added ✓" : "Add Item"%>

                                </button>

                            </form>

                            <%
                            } else {
                            %>

                            <button type="button"
                                    class="add-item-btn"
                                    disabled>
                                Unavailable
                            </button>

                            <%
                            }
                            %>

                        </div>

                    </div>

                    <!-- DESCRIPTION -->

                    <p class="description">
                        <%=menu.getDescription()%>
                    </p>

                    <!-- FOOTER -->

                    <div class="card-footer">

                        <span class="availability <%=menu.isAvailable() ? "yes" : "no"%>">

                            <%=menu.isAvailable() ? "● Available" : "● Unavailable"%>

                        </span>

                    </div>

                </div>

            </article>

            <%
                }

            } else {
            %>

            <div class="empty-state" style="display: block;">

                <strong>No menu items available</strong>

                Please check back later.

            </div>

            <%
            }
            %>

        </div>

        <!-- SEARCH EMPTY STATE -->

        <div class="empty-state" id="emptyState">

            <strong>No menu items found</strong>

            Try another item name.

        </div>

    </section>

</main>

<!-- FOOTER -->

<footer class="footer">
    © 2026 manaFood. Made for food lovers.
</footer>

<!-- JAVASCRIPT: SEARCH ONLY -->

<script>

function filterMenuItems() {

    const search = document
        .getElementById("menuSearch")
        .value.trim()
        .toLowerCase();

    const cards = document.querySelectorAll(".menu-card");

    let visibleCount = 0;

    cards.forEach(card => {

        const name =
            (card.dataset.name || "").toLowerCase();

        const description =
            (card.dataset.description || "").toLowerCase();

        const matchesSearch =
            !search ||
            name.includes(search) ||
            description.includes(search);

        card.style.display = matchesSearch ? "" : "none";

        if (matchesSearch) {
            visibleCount++;
        }

    });

    document.getElementById("emptyState").style.display =
        visibleCount === 0 ? "block" : "none";

}

document.getElementById("menuSearch")
    .addEventListener("input", filterMenuItems);

</script>

</body>
</html>
