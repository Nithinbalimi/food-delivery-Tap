
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String contextPath = request.getContextPath();
    String savedLocation = (String) session.getAttribute("deliveryLocation");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Choose Location | manaFood</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: #050b07;
    color: white;
    font-family: Arial, sans-serif;
}

.navbar {
    height: 85px;
    padding: 0 7%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: #101b13;
    border-bottom: 1px solid #263b2b;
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

.nav-links {
    display: flex;
    gap: 30px;
}

.nav-links a {
    color: white;
    text-decoration: none;
    font-size: 15px;
}

.nav-links a:hover {
    color: #19e83d;
}

.container {
    width: 90%;
    max-width: 600px;
    margin: 65px auto;
    background: #101b13;
    border: 1px solid #263b2b;
    border-radius: 15px;
    padding: 35px;
}

h1 {
    text-align: center;
    margin-bottom: 10px;
}

.subtitle {
    color: #a5ada6;
    text-align: center;
    margin-bottom: 30px;
}

.location-btn {
    width: 100%;
    padding: 15px;
    border: none;
    border-radius: 8px;
    background: #19e83d;
    color: black;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

.location-btn:hover {
    background: #12c932;
}

.status {
    color: #19e83d;
    text-align: center;
    margin: 15px 0;
    font-size: 14px;
}

.or {
    text-align: center;
    color: #a5ada6;
    margin: 25px 0;
}

label {
    display: block;
    margin: 15px 0 8px;
}

input {
    width: 100%;
    padding: 13px;
    border-radius: 7px;
    border: 1px solid #35483a;
    background: #071009;
    color: white;
    outline: none;
}

input:focus {
    border-color: #19e83d;
}

.save-btn {
    width: 100%;
    margin-top: 25px;
    padding: 15px;
    background: #19e83d;
    border: none;
    border-radius: 8px;
    color: black;
    font-weight: bold;
    font-size: 16px;
    cursor: pointer;
}

.error {
    color: #ff7777;
    text-align: center;
    margin-top: 12px;
}
</style>
</head>

<body>

<nav class="navbar">
    <a href="<%= contextPath %>/callHome" class="logo">
        mana<span>Food.</span>
    </a>

    <div class="nav-links">
        <a href="<%= contextPath %>/callHome">Home</a>
        <a href="<%= contextPath %>/location.jsp">Location</a>
        <a href="<%= contextPath %>/cart.jsp">Cart</a>
        <a href="<%= contextPath %>/profileServlet">Profile</a>
    </div>
</nav>

<div class="container">

    <h1>Choose Your Location</h1>

    <p class="subtitle">
        Select where you want your delicious food delivered.
    </p>

    <button type="button" class="location-btn"
            onclick="getCurrentLocation()">
        &#128205; Use My Current Location
    </button>

    <p class="status" id="locationStatus"></p>

    <div class="or">OR ENTER YOUR ADDRESS</div>

    <form action="<%= contextPath %>/saveLocation" method="post">

        <label>Delivery Address</label>

        <input type="text"
               name="deliveryLocation"
               id="deliveryLocation"
               placeholder="Enter your complete delivery address"
               value="<%= savedLocation == null ? "" : savedLocation %>"
               required>

        <input type="hidden" name="latitude" id="latitude">
        <input type="hidden" name="longitude" id="longitude">

        <button type="submit" class="save-btn">
            Save Location
        </button>

    </form>

    <p class="error" id="locationError"></p>

</div>

<script>

function getCurrentLocation() {

    const status = document.getElementById("locationStatus");
    const error = document.getElementById("locationError");

    error.textContent = "";

    if (!navigator.geolocation) {
        error.textContent = "Your browser does not support location.";
        return;
    }

    status.textContent = "Detecting your current location...";

    navigator.geolocation.getCurrentPosition(

        function(position) {

            const latitude = position.coords.latitude;
            const longitude = position.coords.longitude;

            document.getElementById("latitude").value = latitude;
            document.getElementById("longitude").value = longitude;

            status.textContent =
                "Location detected! Latitude: " +
                latitude.toFixed(5) +
                ", Longitude: " +
                longitude.toFixed(5) +
                ". Please enter your delivery address below.";

        },

        function() {
            status.textContent = "";
            error.textContent ="Unable to detect location. Please allow location permission or enter your address manually.";
        }

    );
}

</script>

</body>
</html>
