<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         isELIgnored="false" %>

<%@ taglib
    prefix="c"
    uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>JobHub | Job Details</title>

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

        <a
            class="navbar-brand"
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

        <div
            class="collapse navbar-collapse"
            id="navbarNav">

            <ul class="navbar-nav ms-auto align-items-lg-center">

                <li class="nav-item">

                    <a
                        class="nav-link"
                        href="${pageContext.request.contextPath}/home">

                        Home

                    </a>

                </li>

                <li class="nav-item">

                    <a
                        class="nav-link"
                        href="${pageContext.request.contextPath}/viewalljobs">

                        All Jobs

                    </a>

                </li>

                <li class="nav-item">

                    <a
                        class="nav-link"
                        href="https://telusko.com/"
                        target="_blank">

                        Contact

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>


<!-- ================= DETAILS ================= -->

<main class="details-page">

    <div class="container">

        <a
            href="${pageContext.request.contextPath}/viewalljobs"
            class="back-link">

            ← Back to all jobs

        </a>


        <div class="details-card">


            <!-- HEADER -->

            <div class="details-header">

                <div class="details-avatar">

                    ${jobPost.postProfile.substring(0,1)}

                </div>

                <div class="details-header-content">

                    <span class="job-status">
                        Open Position
                    </span>

                    <h1>
                        ${jobPost.postProfile}
                    </h1>

                    <p>
                        Job ID #${jobPost.postId}
                    </p>

                </div>

            </div>


            <!-- CONTENT -->

            <div class="details-content">


                <!-- DESCRIPTION -->

                <section class="detail-section">

                    <h2>
                        About the Role
                    </h2>

                    <p>
                        ${jobPost.postDesc}
                    </p>

                </section>


                <!-- EXPERIENCE -->

                <section class="detail-section">

                    <h2>
                        Experience Required
                    </h2>

                    <div class="experience-box">

                        <span class="experience-number">

                            ${jobPost.reqExperience}

                        </span>

                        <span>

                            years of professional experience

                        </span>

                    </div>

                </section>


                <!-- TECH -->

                <section class="detail-section">

                    <h2>
                        Required Technologies
                    </h2>

                    <div class="tech-stack large-stack">

                        <c:forEach
                            var="tech"
                            items="${jobPost.postTechStack}">

                            <span class="tech-badge">

                                ${tech}

                            </span>

                        </c:forEach>

                    </div>

                </section>


                <!-- ACTION -->

                <section class="apply-section">

                    <div>

                        <h3>
                            Interested in this opportunity?
                        </h3>

                        <p>
                            Take the next step in your career journey.
                        </p>

                    </div>

                    <a
                        href="mailto:careers@example.com"
                        class="btn btn-primary">

                        Apply Now →

                    </a>

                </section>


            </div>

        </div>

    </div>

</main>


<!-- ================= FOOTER ================= -->

<footer class="simple-footer">

    <div class="container">

        © 2026 JobHub. All rights reserved.

    </div>

</footer>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>