
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders - manaFood</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            width: 100%;
            height: 100%;
            background: #000;
            overflow: hidden;
        }

        video {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }
    </style>
</head>

<body>

    <video id="myOrdersVideo" autoplay muted playsinline>
    <source src="<%= contextPath %>/assets/videos/myorders-intro.mp4"
            type="video/mp4">
</video>

    <script>
        const video = document.getElementById("myOrdersVideo");

        // Play video
        video.play().catch(function(error) {
            console.log("Video playback error:", error);
        });

        // After video finishes, open My Orders
        video.addEventListener("ended", function() {
            window.location.href =
                "<%= contextPath %>/myOrders?showOrders=true";
        });

        // If video cannot load, open My Orders
        video.addEventListener("error", function() {
            console.log("Video file could not be loaded.");
            window.location.href =
                "<%= contextPath %>/myOrders?showOrders=true";
        });
    </script>

</body>
</html>
