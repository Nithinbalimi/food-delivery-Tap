<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>

<%@ page import="com.tap.model.Restaurant"%>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodieHub | Discover Restaurants</title>

<style>

:root {

	--primary: #f15a24;

	--primary-dark: #d94816;

	--ink: #202124;

	--muted: #777b83;

	--line: #eceef1;

	--surface: #ffffff;

	--page: #faf9f7;

	--green: #168548;

}

* {

	box-sizing: border-box;

}

body {

	margin: 0;

	background: var(--page);

	color: var(--ink);

	font-family: Inter, "Segoe UI", Arial, sans-serif;

}

a {

	color: inherit;

	text-decoration: none;

}

.topbar {

	position: sticky;

	top: 0;

	z-index: 10;

	display: flex;

	align-items: center;

	justify-content: space-between;

	gap: 20px;

	padding: 15px max(5vw, 22px);

	background: rgba(255, 255, 255, .96);

	border-bottom: 1px solid var(--line);

	backdrop-filter: blur(12px);

}

.brand {

	font-size: 25px;

	font-weight: 850;

	letter-spacing: -1px;

}

.brand span {

	color: var(--primary);

}

.location {

	color: var(--muted);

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

	background: #fff1eb;

	color: var(--primary-dark);

}

/* Added navbar profile icon */

.profile-link {

	display: inline-flex;

	align-items: center;

	justify-content: center;

	width: 42px;

	height: 42px;

	padding: 0;

	border: 1px solid #ffd2c0;

	border-radius: 50%;

	background: #fff1eb;

	color: var(--primary-dark);

	font-size: 20px;

	line-height: 1;

	flex: 0 0 42px;

}

.profile-link:hover {

	background: #ffe2d4;

	border-color: var(--primary);

}

.hero {

	padding: 46px max(5vw, 22px) 34px;

	background: linear-gradient(115deg, #fff1e9 0%, #fff9f4 55%, #fff 100%);

}

.hero-inner {

	max-width: 1180px;

	margin: auto;

}

.eyebrow {

	display: inline-block;

	padding: 7px 11px;

	border-radius: 30px;

	background: #ffe2d4;

	color: #b83c13;

	font-size: 12px;

	font-weight: 800;

	letter-spacing: .5px;

	text-transform: uppercase;

}

h1 {

	max-width: 650px;

	margin: 15px 0 10px;

	font-size: clamp(32px, 5vw, 52px);

	line-height: 1.08;

	letter-spacing: -1.8px;

}

.hero p {

	color: #686b70;

	font-size: 16px;

	margin: 0 0 24px;

}

.search-wrap {

	display: flex;

	max-width: 720px;

	background: white;

	border: 1px solid #eee;

	border-radius: 14px;

	padding: 7px;

	box-shadow: 0 10px 28px rgba(60, 35, 20, .08);

}

.search-wrap input {

	flex: 1;

	min-width: 0;

	border: 0;

	outline: 0;

	padding: 12px 14px;

	font-size: 15px;

	background: transparent;

}

.search-icon {

	align-self: center;

	padding-left: 12px;

	font-size: 18px;

}

.search-wrap button {

	border: 0;

	border-radius: 10px;

	padding: 0 22px;

	background: var(--primary);

	color: white;

	font-weight: 750;

	cursor: pointer;

}

.search-wrap button:hover {

	background: var(--primary-dark);

}

.container {

	max-width: 1180px;

	margin: auto;

	padding: 30px 22px 60px;

}

.section-heading {

	display: flex;

	align-items: end;

	justify-content: space-between;

	gap: 15px;

	margin-bottom: 17px;

}

h2 {

	margin: 0;

	font-size: 23px;

	letter-spacing: -.5px;

}

.subheading {

	margin: 6px 0 0;

	color: var(--muted);

	font-size: 13px;

}

.categories {

	display: flex;

	gap: 12px;

	overflow-x: auto;

	padding: 4px 1px 24px;

}

.category {

	flex: 0 0 auto;

	display: flex;

	align-items: center;

	gap: 9px;

	border: 1px solid var(--line);

	background: white;

	border-radius: 30px;

	padding: 10px 16px;

	font-size: 13px;

	font-weight: 700;

	color: #45484d;

	cursor: pointer;

}

.category:hover, .category.active {

	border-color: #ffc4ad;

	background: #fff1eb;

	color: var(--primary-dark);

}

.filters {

	display: flex;

	flex-wrap: wrap;

	gap: 9px;

	margin: 0 0 23px;

}

.filter {

	border: 1px solid #e5e6e8;

	border-radius: 30px;

	padding: 9px 14px;

	background: white;

	color: #555960;

	font-size: 12px;

	font-weight: 700;

	cursor: pointer;

}

.filter.active {

	background: #292b2f;

	color: white;

	border-color: #292b2f;

}

.restaurant-grid {

	display: grid;

	grid-template-columns: repeat(3, minmax(0, 1fr));

	gap: 22px;

}

.restaurant-card {

	display: block;

	width: 100%;

	overflow: hidden;

	background: var(--surface);

	border: 1px solid #eeeff1;

	border-radius: 17px;

	color: inherit;

	text-decoration: none;

	cursor: pointer;

	transition: transform .2s ease, box-shadow .2s ease;

}

.restaurant-card:focus-visible {

	outline: 3px solid var(--primary);

	outline-offset: 4px;

}

.restaurant-card:hover {

	transform: translateY(-4px);

	box-shadow: 0 14px 30px rgba(28, 30, 35, .09);

}

.image-wrap {

	height: 190px;

	position: relative;

	background: #eee9e5;

	overflow: hidden;

}

.restaurant-image {

	width: 100%;

	height: 100%;

	object-fit: cover;

	display: block;

}

.delivery-pill {

	position: absolute;

	right: 12px;

	bottom: 12px;

	background: rgba(255, 255, 255, .96);

	color: #282a2d;

	border-radius: 7px;

	padding: 7px 10px;

	font-size: 11px;

	font-weight: 850;

	box-shadow: 0 2px 8px rgba(0, 0, 0, .12);

}

.inactive-pill {

	position: absolute;

	left: 12px;

	top: 12px;

	border-radius: 7px;

	padding: 7px 10px;

	background: #292b2f;

	color: white;

	font-size: 11px;

	font-weight: 800;

}

.card-body {

	padding: 15px 16px 17px;

}

.name-row {

	display: flex;

	justify-content: space-between;

	align-items: flex-start;

	gap: 10px;

}

.restaurant-name {

	margin: 0;

	font-size: 17px;

	line-height: 1.3;

	font-weight: 800;

}

.rating {

	flex: 0 0 auto;

	background: var(--green);

	color: white;

	border-radius: 6px;

	padding: 5px 7px;

	font-size: 12px;

	font-weight: 850;

}

.cuisine {

	color: #777b83;

	font-size: 13px;

	margin: 8px 0 11px;

}

.address {

	color: #777b83;

	font-size: 12px;

	line-height: 1.5;

	min-height: 36px;

}

.card-footer {

	display: flex;

	align-items: center;

	justify-content: space-between;

	gap: 10px;

	border-top: 1px dashed #e7e8ea;

	margin-top: 13px;

	padding-top: 12px;

	color: #646970;

	font-size: 12px;

}

.status {

	font-weight: 800;

}

.status.open {

	color: var(--green);

}

.status.closed {

	color: #c23c32;

}

.empty {

	display: none;

	padding: 45px 20px;

	text-align: center;

	background: white;

	border: 1px dashed #ddd;

	border-radius: 15px;

	color: var(--muted);

}

.empty strong {

	display: block;

	color: var(--ink);

	font-size: 18px;

	margin-bottom: 7px;

}

.footer {

	text-align: center;

	color: #888b91;

	font-size: 12px;

	padding: 22px;

}

@media ( max-width : 900px) {

	.restaurant-grid {

		grid-template-columns: repeat(2, minmax(0, 1fr));

	}

}

@media ( max-width : 600px) {

	.topbar {

		padding: 13px 18px;

	}

	.top-link.hide-mobile {

		display: none;

	}

	.hero {

		padding: 35px 20px 28px;

	}

	.container {

		padding: 25px 17px 45px;

	}

	.restaurant-grid {

		grid-template-columns: 1fr;

		gap: 16px;

	}

	.image-wrap {

		height: 205px;

	}

	.search-wrap button {

		padding: 0 15px;

	}

}

/* =========================

   UPDATED NAVBAR

========================= */

.brand-section {

	display: flex;

	flex-direction: column;

	gap: 3px;

}

.top-actions {

	display: flex;

	align-items: center;

	justify-content: flex-end;

	gap: 14px;

	flex-wrap: wrap;

}

.top-link {

	white-space: nowrap;

}

.signup-btn {

	display: inline-flex;

	align-items: center;

	justify-content: center;

	padding: 10px 17px;

	border-radius: 10px;

	background: var(--primary);

	color: #fff;

	font-size: 14px;

	font-weight: 750;

	white-space: nowrap;

	transition: background .2s ease, transform .2s ease;

}

.signup-btn:hover {

	background: var(--primary-dark);

	transform: translateY(-1px);

}

/* =========================

   UPDATED HERO LAYOUT

========================= */

.hero {

	padding: 48px max(5vw, 22px);

	background: linear-gradient(110deg, #fff0e8 0%, #fff8f3 55%, #fff 100%);

}

.hero-inner {

	width: 100%;

	max-width: 1490px;

	margin: 0 auto;

	display: grid;

	grid-template-columns: minmax(0, 1.08fr) minmax(320px, .92fr);

	align-items: center;

	gap: clamp(28px, 4vw, 58px);

}

.hero-content {

	min-width: 0;

}

.hero-content h1 {

	max-width: 760px;

	margin: 18px 0 12px;

	font-size: clamp(38px, 4.2vw, 64px);

	line-height: 1.1;

	letter-spacing: -2px;

}

.hero-content p {

	max-width: 680px;

	margin: 0 0 25px;

	color: #686b70;

	font-size: 17px;

	line-height: 1.6;

}

.hero-content .search-wrap {

	width: 100%;

	max-width: 760px;

	min-height: 70px;

}

/* =========================

   FOOD VIDEO

========================= */

.hero-video-container {

	position: relative;

	width: 100%;

	height: clamp(320px, 25vw, 410px);

	overflow: hidden;

	border-radius: 26px;

	isolation: isolate;

	background: #f1d8ca;

	box-shadow: 0 18px 42px rgba(54, 35, 25, .15);

}

.hero-video {

	display: block;

	width: 100%;

	height: 100%;

	object-fit: cover;

	border-radius: inherit;

}

.video-overlay {

	position: absolute;

	inset: 0;

	z-index: 2;

	display: flex;

	flex-direction: column;

	justify-content: flex-end;

	align-items: flex-start;

	padding: 24px;

	background: linear-gradient(to top, rgba(0, 0, 0, .68), transparent 68%);

	pointer-events: none;

}

.video-tag {

	display: inline-flex;

	align-items: center;

	padding: 8px 13px;

	margin-bottom: 12px;

	border-radius: 30px;

	background: rgba(255, 255, 255, .94);

	color: #292929;

	font-size: 12px;

	font-weight: 800;

}

.live-dot {

	width: 8px;

	height: 8px;

	margin-right: 7px;

	border-radius: 50%;

	background: #21a45d;

}

.video-overlay h3 {

	margin: 0;

	color: #fff;

	font-size: clamp(21px, 2.2vw, 29px);

	line-height: 1.25;

	font-weight: 850;

}

/* =========================

   RESPONSIVE NAVBAR + HERO

========================= */

@media ( max-width : 900px) {

	.hero-inner {

		grid-template-columns: 1fr;

		gap: 30px;

	}

	.hero-video-container {

		height: 310px;

	}

	.hero-content h1 {

		max-width: 760px;

	}

}

@media ( max-width : 600px) {

	.topbar {

		align-items: center;

		padding: 13px 18px;

		gap: 10px;

	}

	.brand {

		font-size: 23px;

	}

	.location {

		max-width: 190px;

		font-size: 11px;

		line-height: 1.35;

	}

	.top-actions {

		gap: 5px;

	}

	.top-link {

		padding: 8px 7px;

		font-size: 12px;

	}

	.top-link.hide-mobile {

		display: none;

	}

	.signup-btn {

		padding: 9px 10px;

		font-size: 12px;

	}

	.hero {

		padding: 35px 20px 30px;

	}

	.hero-content h1 {

		font-size: clamp(36px, 10vw, 46px);

		letter-spacing: -1.3px;

	}

	.hero-content p {

		font-size: 15px;

	}

	.hero-content .search-wrap {

		min-height: 60px;

	}

	.search-wrap button {

		padding: 0 15px;

	}

	.hero-video-container {

		height: 260px;

		border-radius: 18px;

	}

	.video-overlay {

		padding: 18px;

	}

}

.restaurant-card {

    display: block;

    color: inherit;

    text-decoration: none;

    cursor: pointer;

}

.restaurant-card:focus-visible {

    outline: 3px solid var(--primary);

    outline-offset: 4px;

}

/* COLOR THEME ONLY — dark green and black */

:root {

    --primary: #20f51b;

    --primary-dark: #16c914;

    --ink: #e8f0e8;

    --muted: #9aa69b;

    --line: #26352a;

    --surface: #111a13;

    --page: #050b07;

    --green: #20e64a;

}

body {

    background: var(--page);

    color: var(--ink);

}

.topbar {

    background: rgba(5, 11, 7, .96);

    border-bottom-color: #26352a;

}

.brand span {

    color: var(--primary);

}

.location {

    color: white;

    text-decoration: none;

    cursor: pointer;

    display: inline-block;

}

.location:hover {

    color: #19e83d;

}

.subheading,

.cuisine,

.address {

    color: #9aa69b;

}

.top-link:hover {

    background: #142719;

    color: var(--primary);

}

.profile-link {

    border-color: #28532b;

    background: #142719;

    color: var(--primary);

}

.profile-link:hover {

    background: #1b3520;

    border-color: var(--primary);

}

.hero {

    background: linear-gradient(110deg, #050b07 0%, #08120a 55%, #050b07 100%);

}

.eyebrow {

    background: #142719;

    color: #a9f5a5;

}

.hero-content p {

    color: #9aa69b;

}

.search-wrap {

    background: #0e180f;

    border-color: #2a3d2c;

    box-shadow: 0 10px 28px rgba(0, 0, 0, .25);

}

.search-wrap input {

    color: #e8f0e8;

}

.search-wrap input::placeholder {

    color: #8c998e;

}

.category {

    border-color: #29372c;

    background: #111a13;

    color: #dce8dd;

}

.category:hover,

.category.active {

    border-color: #20e64a;

    background: #142719;

    color: #20f51b;

}

.filter {

    border-color: #29372c;

    background: #111a13;

    color: #b7c3b8;

}

.filter.active {

    background: #20f51b;

    color: #061006;

    border-color: #20f51b;

}

.restaurant-card {

    background: #111a13;

    border-color: #29372c;

    color: #e8f0e8;

}

.restaurant-card:hover {

    box-shadow: 0 14px 30px rgba(0, 0, 0, .35);

}

.image-wrap {

    background: #172219;

}

.delivery-pill {

    background: rgba(8, 18, 10, .96);

    color: #dce8dd;

}

.inactive-pill {

    background: #29332b;

    color: #e8f0e8;

}

.rating {

    background: #20e64a;

    color: #061006;

}

.card-footer {

    border-top-color: #29372c;

    color: #9aa69b;

}

.status.open {

    color: #65e875;

}

.status.closed {

    color: #ff7770;

}

.empty {

    background: #111a13;

    border-color: #344237;

    color: #9aa69b;

}

.empty strong {

    color: #e8f0e8;

}

.footer {

    color: #7f8b81;

}

.hero-video-container {

    background: #111a13;

    box-shadow: 0 18px 42px rgba(0, 0, 0, .35);

}

.video-tag {

    background: rgba(8, 18, 10, .94);

    color: #dce8dd;

}

.live-dot {

    background: #20e64a;

}

/* =================================
   SINGLE-SET CUISINE MARQUEE
================================= */
.categories {
    display: block;
    width: 100%;
    overflow: hidden;
    padding: 8px 1px 24px;
    position: relative;
}

.categories-track {
    display: flex;
    width: max-content;
    align-items: center;
    animation: cuisineMarquee 36s linear infinite;
    will-change: transform;
}

.category-group {
    display: flex;
    align-items: center;
    gap: 14px;
    flex-shrink: 0;
}

.category {
    flex: 0 0 auto;
    min-width: 118px;
    justify-content: center;
    padding: 11px 17px;
    font-size: 13px;
    white-space: nowrap;
}

.categories:hover .categories-track {
    animation-play-state: paused;
}

@keyframes cuisineMarquee {
    from {
        transform: translateX(100vw);
    }
    to {
        transform: translateX(-100%);
    }
}

@media (max-width: 600px) {
    .categories-track {
        animation-duration: 32s;
    }

    .category-group {
        gap: 10px;
    }

    .category {
        min-width: 108px;
        padding: 10px 14px;
        font-size: 12px;
    }
}

@media (prefers-reduced-motion: reduce) {
    .categories-track {
        animation: none;
    }
}

</style>

</head>

<body>

	<header class="topbar">

		<div class="brand-section">

			<a class="brand" href="${pageContext.request.contextPath}/callHome">mana<span>Food.</span></a>

			<a href="${pageContext.request.contextPath}/location.jsp" class="location">

   				 ⌖ Delivering deliciousness to your doorstep

			</a>

		</div>

		<nav class="top-actions" aria-label="Main navigation">

			<a class="top-link hide-mobile"

				href="${pageContext.request.contextPath}/callHome">Home</a> <a class="top-link" href="${pageContext.request.contextPath}/location.jsp">⌖ Location</a> <a

				class="top-link" href="${pageContext.request.contextPath}/cart.jsp">🛒

				Cart</a> <a class="top-link"

				href="${pageContext.request.contextPath}/login.html">Login</a> <a

				class="signup-btn" href="${pageContext.request.contextPath}/signup.html">Sign

				Up</a>

			<a class="profile-link" href="${pageContext.request.contextPath}/profileServlet" title="Profile" aria-label="Profile">👤</a>

		</nav>

	</header>

	<section class="hero">

		<div class="hero-inner">

			<!-- LEFT: HERO TEXT AND RESTAURANT SEARCH -->

			<div class="hero-content">

				<span class="eyebrow">Good food. Good mood.</span>

				<h1>Your next favourite meal is just a click away.</h1>

				<p>Discover restaurants, explore cuisines and get your cravings

					delivered.</p>

				<div class="search-wrap">

					<span class="search-icon">⌕</span> <input type="search"

						id="restaurantSearch"

						placeholder="Search restaurant, cuisine or address..."

						aria-label="Search restaurants">

					<button type="button" onclick="filterRestaurants()">Search</button>

				</div>

			</div>

			<!-- RIGHT: AUTOPLAYING FOOD VIDEO -->

			<div class="hero-video-container">

				<video class="hero-video" autoplay muted loop playsinline

					preload="metadata"

					poster="${pageContext.request.contextPath}/assets/images/food-video-poster.jpg">

					<source

						src="${pageContext.request.contextPath}/assets/videos/food-showcase.mp4"

						type="video/mp4">

					Your browser does not support HTML5 video.

				</video>

				<div class="video-overlay">

					<span class="video-tag"><span class="live-dot"></span> Fresh

						& Delicious</span>

					<h3>

						Taste happiness<br>in every bite!

					</h3>

				</div>

			</div>

		</div>

	</section>

	<main class="container">

		<section>

			<div class="section-heading">

				<div>

					<h2>Explore cuisines</h2>

					<p class="subheading">What are you craving today?</p>

				</div>

			</div>

			<div class="categories">
    <div class="categories-track">
<div class="category-group">

            <button class="category active" type="button"

                data-cuisine="all" onclick="selectCuisine(this)">

                🍽️ All

            </button>

            <button class="category" type="button"

                data-cuisine="biryani" onclick="selectCuisine(this)">

                🍛 Biryani

            </button>

            <button class="category" type="button"

                data-cuisine="pizza" onclick="selectCuisine(this)">

                🍕 Pizza

            </button>

            <button class="category" type="button"

                data-cuisine="burger" onclick="selectCuisine(this)">

                🍔 Burgers

            </button>

            <button class="category" type="button"

                data-cuisine="south indian" onclick="selectCuisine(this)">

                🥞 South Indian

            </button>

            <button class="category" type="button"

                data-cuisine="chinese" onclick="selectCuisine(this)">

                🥡 Chinese

            </button>

            <button class="category" type="button"

                data-cuisine="dessert" onclick="selectCuisine(this)">

                🍰 Desserts

            </button>

        </div>
    </div>
</div>
</div>

		</section>

		<section>

			<div class="section-heading">

				<div>

					<h2>Restaurants near you</h2>

					<p class="subheading">Find a place you'll love.</p>

				</div>

			</div>

			<div class="filters">

				<button class="filter active" type="button" data-filter="all"

					onclick="selectStatus(this)">All restaurants</button>

				<button class="filter" type="button" data-filter="active"

					onclick="selectStatus(this)">Open now</button>

				<button class="filter" type="button" data-filter="top"

					onclick="selectStatus(this)">Rating 4.0+</button>

			</div>

			<div class="restaurant-grid" id="restaurantGrid">

				<%-- The controller/servlet must set request attribute "restaurantList".

                 Each item should expose: name, cuisineType, deliveryTime,

                 address, rating, isActive and imagePath. --%>

				<%

   				 	List<Restaurant> restaurantList =

        			(List<Restaurant>) request.getAttribute("restaurantList");

    				if (restaurantList != null && !restaurantList.isEmpty()) {

        			for (Restaurant restaurant : restaurantList) {

				%>

					<a class="restaurant-card"

                   href="${pageContext.request.contextPath}/callMenu?restaurantId=<%= restaurant.getRestaruntId() %>"

                   aria-label="View menu for <%= restaurant.getName() %>"

                   data-name="<%= restaurant.getName() %>"

                   data-cuisine="<%= restaurant.getCuisineType() %>"

                   data-address="<%= restaurant.getAddress() %>"

                   data-active="<%= restaurant.isActive() %>"

                   data-rating="<%= restaurant.getRating() %>">

						<div class="image-wrap">

							<img class="restaurant-image"

								src="<%= request.getContextPath() + "/" + restaurant.getImagePath() %>"

								alt="<%= restaurant.getName() %>">

							<% if (!restaurant.isActive()) { %>

							<span class="inactive-pill"> Currently closed </span>

							<% } %>

							<span class="delivery-pill"> ◷ <%= restaurant.getDeliveryTime() %>

								mins

							</span>

						</div>

						<div class="card-body">

							<div class="name-row">

								<h3 class="restaurant-name">

									<%= restaurant.getName() %>

								</h3>

								<span class="rating"> ★ <%= restaurant.getRating() %>

								</span>

							</div>

							<p class="cuisine">

								<%= restaurant.getCuisineType() %>

							</p>

							<div class="address">

								⌖

								<%= restaurant.getAddress() %>

							</div>

							<div class="card-footer">

								<span>Delivery available</span> <span

									class="status <%= restaurant.isActive() ? "open" : "closed" %>">

									<% if (restaurant.isActive()) { %> ● Open <% } else { %> ● Closed <% } %>

								</span>

							</div>

						</div>

					</a> <%

        }

    } else {

%>

					<div class="empty" style="display: block;">

						<strong>No restaurants available</strong> Please check back later.

					</div>

				<%

    }

%>

			</div>

			<div class="empty" id="emptyState">

				<strong>No restaurants found</strong> Try another restaurant name or

				choose a different filter.

			</div>

		</section>

	</main>

	<footer class="footer">© 2026 FoodieHub. Made for food lovers.</footer>

	<script>

    let selectedCuisine = "all";

    let selectedStatus = "all";

    function filterRestaurants() {

        const search = document.getElementById("restaurantSearch").value.trim().toLowerCase();

        const cards = document.querySelectorAll(".restaurant-card");

        let visibleCount = 0;

        cards.forEach(card => {

            const name = (card.dataset.name || "").toLowerCase();

            const cuisine = (card.dataset.cuisine || "").toLowerCase();

            const address = (card.dataset.address || "").toLowerCase();

            const active = String(card.dataset.active).toLowerCase() === "true";

            const rating = parseFloat(card.dataset.rating) || 0;

            const matchesSearch = !search || name.includes(search) || cuisine.includes(search) || address.includes(search);

            const matchesCuisine = selectedCuisine === "all" || cuisine.includes(selectedCuisine);

            const matchesStatus = selectedStatus === "all"

                || (selectedStatus === "active" && active)

                || (selectedStatus === "top" && rating >= 4.0);

            const show = matchesSearch && matchesCuisine && matchesStatus;

            card.style.display = show ? "" : "none";

            if (show) visibleCount++;

        });

        document.getElementById("emptyState").style.display = visibleCount === 0 ? "block" : "none";

    }

    function selectCuisine(button) {

        document.querySelectorAll(".category").forEach(item => item.classList.remove("active"));

        button.classList.add("active");

        selectedCuisine = button.dataset.cuisine;

        filterRestaurants();

    }

    function selectStatus(button) {

        document.querySelectorAll(".filter").forEach(item => item.classList.remove("active"));

        button.classList.add("active");

        selectedStatus = button.dataset.filter;

        filterRestaurants();

    }

    document.getElementById("restaurantSearch").addEventListener("input", filterRestaurants);

</script>

</body>

</html>
