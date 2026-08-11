<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <meta name="description"
          content="Modern Job Portal - Find and post your next career opportunity">

    <title>JobHub | Home</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg sticky-top">

    <div class="container">

        <a class="navbar-brand"
           href="${pageContext.request.contextPath}/home">

            <span class="brand-icon">J</span>
            JobHub

        </a>

        <button
            class="navbar-toggler"
            type="button"
            data-bs-toggle="collapse"
            data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="navbarNav">

            <ul class="navbar-nav ms-auto align-items-lg-center">

                <li class="nav-item">
                    <a class="nav-link active"
                       href="${pageContext.request.contextPath}/home">
                        Home
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/viewalljobs">
                        All Jobs
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="https://telusko.com/"
                       target="_blank">
                        Contact
                    </a>
                </li>

                <li class="nav-item ms-lg-3 mt-2 mt-lg-0">

                    <a class="btn btn-primary nav-button"
                       href="${pageContext.request.contextPath}/addjob">

                        Post a Job

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>


<!-- ================= HERO ================= -->

<section class="hero-section">

    <div class="container">

        <div class="hero-content">

            <div class="hero-badge">
                <span class="pulse-dot"></span>
                Discover your next opportunity
            </div>

            <h1 class="hero-title">

                Build Your Future.
                <br>

                <span>Find the Right Job.</span>

            </h1>

            <p class="hero-description">

                Explore exciting career opportunities, discover
                companies looking for talented developers, and
                take the next step in your professional journey.

            </p>

            <div class="hero-actions">

                <a
                    href="${pageContext.request.contextPath}/viewalljobs"
                    class="btn btn-primary btn-lg">

                    Explore Jobs
                    <span class="arrow">→</span>

                </a>

                <a
                    href="${pageContext.request.contextPath}/addjob"
                    class="btn btn-outline-primary btn-lg">

                    Post a Job

                </a>

            </div>

            <div class="hero-stats">

                <div>
                    <strong>100+</strong>
                    <span>Opportunities</span>
                </div>

                <div>
                    <strong>50+</strong>
                    <span>Technologies</span>
                </div>

                <div>
                    <strong>24/7</strong>
                    <span>Access</span>
                </div>

            </div>

        </div>

    </div>

</section>


<!-- ================= FEATURES ================= -->

<section class="features-section">

    <div class="container">

        <div class="section-heading">

            <span class="section-label">
                EVERYTHING YOU NEED
            </span>

            <h2>
                Your career journey starts here
            </h2>

            <p>
                Simple tools to discover opportunities and
                connect great talent with great jobs.
            </p>

        </div>


        <div class="row g-4">

            <!-- Explore -->

            <div class="col-md-6">

                <div class="feature-card">

                    <div class="feature-icon blue-icon">
                        ↗
                    </div>

                    <div>

                        <h3>Explore Jobs</h3>

                        <p>
                            Browse available positions and find
                            opportunities that match your skills,
                            experience, and career goals.
                        </p>

                        <a
                            href="${pageContext.request.contextPath}/viewalljobs"
                            class="feature-link">

                            View all jobs →
                        </a>

                    </div>

                </div>

            </div>


            <!-- Post -->

            <div class="col-md-6">

                <div class="feature-card">

                    <div class="feature-icon green-icon">
                        +
                    </div>

                    <div>

                        <h3>Post a Job</h3>

                        <p>
                            Looking for talented developers?
                            Publish a job opportunity and reach
                            candidates with the right skills.
                        </p>

                        <a
                            href="${pageContext.request.contextPath}/addjob"
                            class="feature-link">

                            Create a job →
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>


<!-- ================= CTA ================= -->

<section class="cta-section">

    <div class="container">

        <div class="cta-card">

            <div>

                <span class="section-label">
                    READY FOR THE NEXT STEP?
                </span>

                <h2>
                    Your next opportunity could be one click away.
                </h2>

                <p>
                    Start exploring jobs or publish your own
                    opportunity today.
                </p>

            </div>

            <a
                href="${pageContext.request.contextPath}/viewalljobs"
                class="btn btn-light btn-lg">

                Browse Jobs →

            </a>

        </div>

    </div>

</section>


<!-- ================= FOOTER ================= -->

<footer class="footer">

    <div class="container">

        <div class="footer-content">

            <div>

                <a
                    class="footer-brand"
                    href="${pageContext.request.contextPath}/home">

                    <span class="brand-icon">J</span>
                    JobHub

                </a>

                <p>
                    Connecting talent with opportunity.
                </p>

            </div>

            <div class="footer-links">

                <a href="${pageContext.request.contextPath}/home">
                    Home
                </a>

                <a href="${pageContext.request.contextPath}/viewalljobs">
                    Jobs
                </a>

                <a href="${pageContext.request.contextPath}/addjob">
                    Post a Job
                </a>

            </div>

        </div>

        <div class="footer-bottom">

            © 2026 JobHub. All rights reserved.

        </div>

    </div>

</footer>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>