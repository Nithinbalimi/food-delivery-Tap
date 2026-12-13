
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Welcome to manaFood</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            width: 100%;
            height: 100vh;
            overflow: hidden;
            background: #000;
        }

        .intro-container {
            width: 100%;
            height: 100%;
            position: relative;
        }

        .intro-container {
    width: 100%;
    height: 100%;
    position: relative;
    background: #000;
}

.intro-container img,
.intro-container video {
    width: 100%;
    height: 100%;
    object-fit: contain;
    object-fit: cover;
    position: absolute;
    top: 0;
    left: 0;
}

/* Poster is visible initially */
#posterImage {
    display: block;
    z-index: 2;
}

/* Video is completely hidden initially */
#introVideo {
    display: none;
    z-index: 1;
}

        .skip-btn {
            position: absolute;
            top: 25px;
            right: 30px;
            padding: 10px 22px;
            background: rgba(0, 0, 0, 0.6);
            color: white;
            border: 1px solid white;
            border-radius: 25px;
            cursor: pointer;
            font-size: 15px;
            z-index: 10;
        }
    </style>
</head>

<body>

    <div class="intro-container">

        <!-- POSTER IMAGE -->
        <img id="posterImage"
             src="<%= request.getContextPath() %>/assets/images/intro-poster.jpg"
             alt="Welcome to manaFood">

        <!-- INTRO VIDEO -->
       <video id="introVideo" muted playsinline preload="auto">

    		<source
        			src="<%= request.getContextPath() %>/assets/videos/intro.mp4"
        			type="video/mp4">

		</video>
        <!-- SKIP BUTTON -->
        <button class="skip-btn" onclick="openHome()">
            Skip Intro
        </button>

    </div>

<script>

    const contextPath = "<%= request.getContextPath() %>";

    const poster = document.getElementById("posterImage");
    const video = document.getElementById("introVideo");

    let redirected = false;

    function openHome() {

        if (redirected) {
            return;
        }

        redirected = true;

        window.location.replace(
            contextPath + "/callHome?introShown=true"
        );
    }

    // Wait for the poster to display for 2 full seconds
    setTimeout(function () {

        // Hide poster
        poster.style.display = "none";

        // Show video
        video.style.display = "block";

        // Start video from the beginning
        video.currentTime = 0;

        video.play().catch(function (error) {
            console.log("Video playback failed:", error);
        });

    }, 2000);

    // Open home page only after video finishes
    video.addEventListener("ended", openHome);

</script>

</body>
</html>
