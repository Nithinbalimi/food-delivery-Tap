
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.User"%>

<%
    String contextPath = request.getContextPath();

    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(contextPath + "/login.html");
        return;
    }

    String name = user.getName() == null ? "" : user.getName();
    String email = user.getEmail() == null ? "" : user.getEmail();
    String address = user.getAddres() == null ? "" : user.getAddres();
    String mobile = String.valueOf(user.getMobile());

    String initial = name.isEmpty()
            ? "U"
            : name.substring(0, 1).toUpperCase();
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Profile | manaFood</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}

/* ================= BODY ================= */

body {
    background: radial-gradient(
        ellipse at top left,
        #102016 0%,
        #070d09 45%,
        #030705 100%
    );
    color: #f2f5f2;
    min-height: 100vh;
}

/* ================= NAVBAR ================= */

.navbar {
    width: 100%;
    min-height: 105px;
    background: #050b07;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 18px 3.7%;
    border-bottom: 1px solid #263329;
    gap: 25px;
}

.brand {
    display: flex;
    flex-direction: column;
    text-decoration: none;
    flex-shrink: 0;
}

.logo {
    font-size: 30px;
    font-weight: bold;
    line-height: 1.1;
    color: #f5f5f5;
}

.logo span {
    color: #19e83d;
}

.tagline {
    margin-top: 8px;
    color: #a5ada6;
    font-size: 14px;
}

/* NAVIGATION LINKS */

.nav-links {
    display: flex;
    align-items: center;
    gap: 30px;
}

.nav-links a {
    text-decoration: none;
    color: #f2f5f2;
    font-size: 15px;
    font-weight: bold;
    white-space: nowrap;
    transition: 0.3s;
}

.nav-links a:hover {
    color: #19e83d;
}

.cart-link {
    padding: 15px 20px;
    border-radius: 12px;
    background: transparent;
    color: #f2f5f2 !important;
}

/* PROFILE ICON */

.profile-icon {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    background: #19e83d;
    color: #050b07;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    font-weight: bold;
    border: none;
    flex-shrink: 0;
    box-shadow: 0 0 15px rgba(25, 232, 61, 0.35);
}

/* ================= PAGE CONTAINER ================= */

.page-container {
    max-width: 1100px;
    margin: 45px auto;
    padding: 0 20px;
}

.page-heading {
    margin-bottom: 30px;
}

.page-heading h1 {
    font-size: 30px;
    margin-bottom: 10px;
    color: #f2f5f2;
}

.page-heading p {
    color: #a5ada6;
    font-size: 15px;
}

/* ================= PROFILE LAYOUT ================= */

.profile-layout {
    display: grid;
    grid-template-columns: 280px 1fr;
    gap: 25px;
}

/* SIDEBAR AND PROFILE CARD */

.profile-sidebar,
.profile-card {
    background: rgba(16, 27, 19, 0.95);
    border: 1px solid #2b3b2e;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.25);
}

/* ================= SIDEBAR ================= */

.profile-sidebar {
    padding: 30px 25px;
    height: fit-content;
}

/* USER AVATAR */

.user-avatar {
    width: 85px;
    height: 85px;
    border-radius: 50%;
    background: #19e83d;
    color: #050b07;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 35px;
    font-weight: bold;
    margin: 0 auto 20px;
    box-shadow: 0 0 20px rgba(25, 232, 61, 0.3);
}

/* USER NAME */

.sidebar-name {
    text-align: center;
    font-size: 20px;
    font-weight: bold;
    margin-bottom: 8px;
    color: #f2f5f2;
    word-break: break-word;
}

/* USER EMAIL */

.sidebar-email {
    text-align: center;
    color: #a5ada6;
    font-size: 13px;
    margin-bottom: 25px;
    word-break: break-word;
}

/* SIDEBAR MENU */

.sidebar-menu {
    border-top: 1px solid #2b392e;
    padding-top: 20px;
}

.sidebar-menu a {
    display: block;
    text-decoration: none;
    color: #cbd4cc;
    padding: 13px 10px;
    border-radius: 8px;
    margin-bottom: 5px;
    transition: 0.3s;
}

.sidebar-menu a:hover {
    background: #19291d;
    color: #19e83d;
}

.sidebar-menu a.active {
    background: #19e83d;
    color: #050b07;
    font-weight: bold;
    box-shadow: 0 0 15px rgba(25, 232, 61, 0.25);
}

/* ================= PROFILE DETAILS ================= */

.profile-card {
    padding: 35px;
}

/* CARD HEADER */

.card-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    gap: 15px;
}

.card-header h2 {
    font-size: 23px;
    color: #f2f5f2;
}

/* EDIT BUTTON */

.edit-btn {
    border: none;
    background: #19e83d;
    color: #050b07;
    padding: 11px 22px;
    border-radius: 7px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    box-shadow: 0 0 12px rgba(25, 232, 61, 0.3);
    transition: 0.3s;
}

.edit-btn:hover {
    background: #13c932;
}

/* ================= FORM FIELDS ================= */

.form-group {
    margin-bottom: 23px;
}

.form-group label {
    display: block;
    font-size: 14px;
    font-weight: bold;
    margin-bottom: 10px;
    color: #cbd4cc;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 14px;
    border: 1px solid #344638;
    border-radius: 8px;
    font-size: 15px;
    outline: none;
    background: #1a271d;
    color: #f2f5f2;
}

.form-group input::placeholder,
.form-group textarea::placeholder {
    color: #89968b;
}

.form-group input:focus,
.form-group textarea:focus {
    border-color: #19e83d;
    box-shadow: 0 0 8px rgba(25, 232, 61, 0.15);
}

.form-group input:disabled,
.form-group textarea:disabled {
    background: #1a271d;
    color: #e0e8e1;
    border-color: #344638;
    opacity: 1;
    cursor: default;
}

.form-group textarea {
    resize: vertical;
    min-height: 90px;
}

/* ================= FORM ACTIONS ================= */

.form-actions {
    display: none;
    gap: 12px;
    margin-top: 30px;
}

.save-btn,
.cancel-btn {
    display: inline-block;
    padding: 13px 25px;
    border-radius: 7px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    text-decoration: none;
    text-align: center;
}

/* SAVE BUTTON */

.save-btn {
    background: #19e83d;
    color: #050b07;
}

.save-btn:hover {
    background: #13c932;
}

/* CANCEL BUTTON */

.cancel-btn {
    background: #263329;
    color: #f2f5f2;
}

.cancel-btn:hover {
    background: #354639;
}

/* ================= FOOTER ================= */

.footer {
    text-align: center;
    padding: 25px;
    color: #89968b;
    font-size: 13px;
    background: transparent;
}

/* ================= RESPONSIVE DESIGN ================= */

@media (max-width: 900px) {

    .navbar {
        padding: 18px 4%;
    }

    .nav-links {
        gap: 16px;
    }

    .nav-links a {
        font-size: 14px;
    }

    .profile-icon {
        width: 48px;
        height: 48px;
    }

    .profile-layout {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 600px) {

    .navbar {
        align-items: flex-start;
        flex-direction: column;
    }

    .nav-links {
        width: 100%;
        flex-wrap: wrap;
        gap: 14px;
    }

    .logo {
        font-size: 26px;
    }

    .tagline {
        font-size: 12px;
    }

    .profile-card {
        padding: 25px 20px;
    }

    .card-header h2 {
        font-size: 20px;
    }

    .card-header {
        align-items: flex-start;
    }

    .edit-btn {
        padding: 10px 15px;
    }

    .form-actions {
        flex-direction: column;
    }
}

</style>

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <a href="<%= contextPath %>/callHome" class="brand">

        <span class="logo">
            mana<span>Food.</span>
        </span>

        <span class="tagline">
            ⌖ Delivering deliciousness to your doorstep
        </span>

    </a>

    <div class="nav-links">

        <a href="<%= contextPath %>/callHome">
            Home
        </a>

        <a href="<%= contextPath %>/location.jsp">
            ⌖ Location
        </a>

        <a href="<%= contextPath %>/cart.jsp" class="cart-link">
            🛒 Cart
        </a>

        <a href="<%= contextPath %>/logoutServlet">
            Logout
        </a>

        <div class="profile-icon">
            <%= initial %>
        </div>

    </div>

</nav>


<!-- ================= PROFILE PAGE ================= -->

<div class="page-container">

    <div class="page-heading">

        <h1>My Profile</h1>

        <p>
            Manage your personal information and account details.
        </p>

    </div>


    <div class="profile-layout">

        <!-- ================= SIDEBAR ================= -->

        <aside class="profile-sidebar">

            <div class="user-avatar">
                <%= initial %>
            </div>

            <div class="sidebar-name">
                <%= name %>
            </div>

            <div class="sidebar-email">
                <%= email %>
            </div>

            <div class="sidebar-menu">

                <a href="#" class="active">
                    Personal Information
                </a>

                <a href="<%= contextPath %>/cart.jsp">
                    My Cart
                </a>

                <a href="<%= contextPath %>/myOrders">
                    My Orders
                </a>

                <a href="<%= contextPath %>/logoutServlet">
                    Logout
                </a>

            </div>

        </aside>


        <!-- ================= PROFILE DETAILS ================= -->

        <section class="profile-card">

            <div class="card-header">

                <h2>Personal Information</h2>

                <button
                    type="button"
                    class="edit-btn"
                    id="editButton"
                    onclick="enableEdit()">

                    Edit Profile

                </button>

            </div>


            <!-- ================= PROFILE FORM ================= -->

            <form
                action="<%= contextPath %>/profileServlet"
                method="post"
                id="profileForm">

                <input type="hidden" name="action" value="update">


                <!-- FULL NAME -->

                <div class="form-group">

                    <label for="name">
                        Full Name
                    </label>

                    <input
                        type="text"
                        id="name"
                        name="name"
                        value="<%= name %>"
                        disabled
                        required>

                </div>


                <!-- EMAIL -->

                <div class="form-group">

                    <label for="email">
                        Email Address
                    </label>

                    <input
                        type="email"
                        id="email"
                        name="email"
                        value="<%= email %>"
                        disabled
                        required>

                </div>


                <!-- MOBILE -->

                <div class="form-group">

                    <label for="mobile">
                        Mobile Number
                    </label>

                    <input
                        type="tel"
                        id="mobile"
                        name="mobile"
                        value="<%= mobile %>"
                        pattern="[0-9]{10}"
                        maxlength="10"
                        disabled
                        required>

                </div>


                <!-- ADDRESS -->

                <div class="form-group">

                    <label for="address">
                        Location / Address
                    </label>

                    <textarea
                        id="address"
                        name="address"
                        disabled
                        required><%= address %></textarea>

                </div>


                <!-- PASSWORD -->

                <div class="form-group">

                    <label for="password">
                        Change Password
                    </label>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="Enter new password"
                        disabled
                        autocomplete="new-password">

                    <p style="color: #89968b; font-size: 12px; margin-top: 8px;">
                        Leave blank if you do not want to change your password.
                    </p>

                </div>


                <!-- SAVE AND CANCEL -->

                <div class="form-actions" id="formActions">

                    <a
                        href="#"
                        class="save-btn"
                        onclick="return saveProfileChanges();">

                        Save Changes

                    </a>

                    <button
                        type="button"
                        class="cancel-btn"
                        onclick="cancelEdit()">

                        Cancel

                    </button>

                </div>

            </form>

        </section>

    </div>

</div>


<!-- ================= FOOTER ================= -->

<footer class="footer">

    © 2026 manaFood. All rights reserved.

</footer>


<!-- ================= JAVASCRIPT ================= -->

<script>

/* ================= ENABLE EDIT ================= */

function enableEdit() {

    const fields = document.querySelectorAll(
        "#profileForm input:not([type='hidden']), #profileForm textarea"
    );

    fields.forEach(function(field) {

        field.disabled = false;

    });

    document.getElementById("editButton").style.display = "none";

    document.getElementById("formActions").style.display = "flex";

    document.getElementById("name").focus();

}


/* ================= SAVE PROFILE ================= */

function saveProfileChanges() {

    const form = document.getElementById("profileForm");

    if (!form.reportValidity()) {

        return false;

    }

    form.requestSubmit();

    return false;

}


/* ================= CANCEL EDIT ================= */

function cancelEdit() {

    window.location.reload();

}

</script>

</body>

</html>
