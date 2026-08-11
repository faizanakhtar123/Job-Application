<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         isELIgnored="false" %>

<%@ taglib
        uri="http://java.sun.com/jsp/jstl/core"
        prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>All Jobs - Faizan Job Portal</title>

    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <link
            rel="stylesheet"
            href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container">

        <a
                class="navbar-brand fw-bold"
                href="${pageContext.request.contextPath}/home">

            Faizan Job Portal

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

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">

                    <a
                            class="nav-link"
                            href="${pageContext.request.contextPath}/home">

                        Home

                    </a>

                </li>

                <li class="nav-item">

                    <a
                            class="nav-link active"
                            href="${pageContext.request.contextPath}/viewalljob">

                        All Jobs

                    </a>

                </li>

                <li class="nav-item">

                    <a
                            class="nav-link"
                            href="${pageContext.request.contextPath}/addjob">

                        Post a Job

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>


<div class="container py-5">

    <div class="d-flex justify-content-between align-items-center mb-5">

        <div>

            <h1 class="fw-bold mb-2">
                Available Jobs
            </h1>

            <p class="text-muted mb-0">
                Explore the latest job opportunities.
            </p>

        </div>

        <a
                href="${pageContext.request.contextPath}/addjob"
                class="btn btn-primary">

            + Post a Job

        </a>

    </div>


    <div class="row g-4">

        <c:choose>

            <c:when test="${not empty jobPosts}">

                <c:forEach
                        var="jobPost"
                        items="${jobPosts}">

                    <div class="col-md-6 col-lg-4">

                        <div class="job-card">

                            <div class="job-card-body">

                                <div
                                        class="d-flex justify-content-between align-items-center mb-3">

                                    <span class="badge bg-primary">

                                        Job #${jobPost.postId}

                                    </span>

                                    <span class="text-muted small">

                                        ${jobPost.reqExperience} years

                                    </span>

                                </div>


                                <h3 class="job-title">

                                    ${jobPost.postProfile}

                                </h3>


                                <p class="job-description">

                                    ${jobPost.postDesc}

                                </p>


                                <div class="mb-3">

                                    <strong>
                                        Experience Required
                                    </strong>

                                    <p class="text-muted mb-0">

                                        ${jobPost.reqExperience}
                                        years

                                    </p>

                                </div>


                                <div class="mb-4">

                                    <strong>
                                        Tech Stack
                                    </strong>

                                    <div class="tech-container mt-2">

                                        <c:forEach
                                                var="tech"
                                                items="${jobPost.postTechStack}">

                                            <span class="tech-badge">

                                                ${tech}

                                            </span>

                                        </c:forEach>

                                    </div>

                                </div>


                                <a
                                        href="${pageContext.request.contextPath}/job/${jobPost.postId}"
                                        class="btn btn-dark w-100">

                                    View Details

                                </a>

                            </div>

                        </div>

                    </div>

                </c:forEach>

            </c:when>


            <c:otherwise>

                <div class="col-12">

                    <div class="empty-state">

                        <div class="mb-3">

                            <span
                                    style="font-size: 50px;">

                                📭

                            </span>

                        </div>

                        <h3 class="fw-bold">

                            No Jobs Available

                        </h3>

                        <p class="text-muted">

                            There are currently no jobs posted.
                            Be the first to create one.

                        </p>

                        <a
                                href="${pageContext.request.contextPath}/addjob"
                                class="btn btn-primary">

                            Post First Job

                        </a>

                    </div>

                </div>

            </c:otherwise>

        </c:choose>

    </div>

</div>


<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>

</body>

</html>