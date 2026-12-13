<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Profile | manaFood</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: black;
            overflow: hidden;
        }

        video {
            width: 100%;
            height: 100vh;
            object-fit: cover;
        }
    </style>
</head>

<body>

    <video id="profileVideo" autoplay muted playsinline>
        <source
            src="<%= request.getContextPath() %>/assets/videos/profile-intro.mp4"
            type="video/mp4">
    </video>

    <script>

        const contextPath = "<%= request.getContextPath() %>";

        const video = document.getElementById("profileVideo");

        // Open profile page after the video finishes
        video.addEventListener("ended", function() {

            window.location.replace(
                contextPath + "/profileServlet?videoPlayed=true"
            );

        });

    </script>

</body>
</html>