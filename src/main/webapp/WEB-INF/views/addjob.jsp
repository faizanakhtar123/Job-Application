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

    <title>JobHub | Post a Job</title>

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
                    <a class="nav-link"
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

            </ul>

        </div>

    </div>

</nav>


<!-- ================= FORM ================= -->

<main class="form-page">

    <div class="container">

        <div class="form-wrapper">

            <div class="form-header">

                <div class="form-icon">
                    +
                </div>

                <div>

                    <h1>
                        Post a New Job
                    </h1>

                    <p>
                        Share an opportunity with talented developers.
                    </p>

                </div>

            </div>


            <form
                action="${pageContext.request.contextPath}/handleForm"
                method="post"
                class="job-form">


                <!-- POST ID -->

                <div class="form-group">

                    <label for="postId">
                        Post ID
                    </label>

                    <input
                        type="number"
                        id="postId"
                        name="postId"
                        class="form-control"
                        placeholder="Enter job ID"
                        required>

                </div>


                <!-- PROFILE -->

                <div class="form-group">

                    <label for="postProfile">
                        Job Profile
                    </label>

                    <input
                        type="text"
                        id="postProfile"
                        name="postProfile"
                        class="form-control"
                        placeholder="e.g. Java Backend Developer"
                        required>

                </div>


                <!-- DESCRIPTION -->

                <div class="form-group">

                    <label for="postDesc">
                        Job Description
                    </label>

                    <textarea
                        id="postDesc"
                        name="postDesc"
                        class="form-control"
                        rows="5"
                        placeholder="Describe the role, responsibilities and requirements..."
                        required></textarea>

                </div>


                <!-- EXPERIENCE -->

                <div class="form-group">

                    <label for="reqExperience">
                        Required Experience
                    </label>

                    <div class="input-with-suffix">

                        <input
                            type="number"
                            id="reqExperience"
                            name="reqExperience"
                            class="form-control"
                            min="0"
                            max="50"
                            placeholder="e.g. 2"
                            required>

                        <span>
                            Years
                        </span>

                    </div>

                </div>


                <!-- TECH STACK -->

                <div class="form-group">

                    <label for="postTechStack">
                        Technology Stack
                    </label>

                    <p class="field-help">
                        Hold Ctrl/Cmd to select multiple technologies.
                    </p>

                    <select
                        multiple
                        id="postTechStack"
                        name="postTechStack"
                        class="form-select tech-select"
                        required>

                        <option value="Java">Java</option>
                        <option value="Spring Boot">Spring Boot</option>
                        <option value="JavaScript">JavaScript</option>
                        <option value="TypeScript">TypeScript</option>
                        <option value="React">React</option>
                        <option value="Angular">Angular</option>
                        <option value="Vue.js">Vue.js</option>
                        <option value="Node.js">Node.js</option>
                        <option value="Express.js">Express.js</option>
                        <option value="Python">Python</option>
                        <option value="Django">Django</option>
                        <option value="Flask">Flask</option>
                        <option value="C++">C++</option>
                        <option value="C#">C#</option>
                        <option value="Go">Go</option>
                        <option value="Rust">Rust</option>
                        <option value="Kotlin">Kotlin</option>
                        <option value="Swift">Swift</option>
                        <option value="PHP">PHP</option>
                        <option value="Laravel">Laravel</option>
                        <option value="Ruby on Rails">Ruby on Rails</option>
                        <option value="HTML5">HTML5</option>
                        <option value="CSS3">CSS3</option>
                        <option value="MySQL">MySQL</option>
                        <option value="PostgreSQL">PostgreSQL</option>
                        <option value="MongoDB">MongoDB</option>
                        <option value="Redis">Redis</option>
                        <option value="Apache Kafka">Apache Kafka</option>
                        <option value="Elasticsearch">Elasticsearch</option>
                        <option value="Docker">Docker</option>
                        <option value="Kubernetes">Kubernetes</option>
                        <option value="Jenkins">Jenkins</option>
                        <option value="AWS">AWS</option>
                        <option value="Azure">Azure</option>
                        <option value="Google Cloud">Google Cloud</option>
                        <option value="Terraform">Terraform</option>
                        <option value="GraphQL">GraphQL</option>
                        <option value="TensorFlow">TensorFlow</option>
                        <option value="PyTorch">PyTorch</option>
                        <option value="Machine Learning">Machine Learning</option>
                        <option value="Artificial Intelligence">
                            Artificial Intelligence
                        </option>
                        <option value="Cybersecurity">Cybersecurity</option>
                        <option value="Blockchain">Blockchain</option>
                        <option value="DevOps">DevOps</option>

                    </select>

                </div>


                <!-- SUBMIT -->

                <div class="form-actions">

                    <a
                        href="${pageContext.request.contextPath}/home"
                        class="btn btn-outline-secondary">

                        Cancel

                    </a>

                    <button
                        type="submit"
                        class="btn btn-primary">

                        Publish Job
                        <span class="arrow">→</span>

                    </button>

                </div>

            </form>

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