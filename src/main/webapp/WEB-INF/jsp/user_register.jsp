<%@ page contentType="text/html; charset=UTF-8"%>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4 d-flex justify-content-center">

    <div class="card shadow-lg p-4" style="max-width: 500px; width: 100%;">

        <h3 class="mb-4 text-center text-primary">User Registration</h3>

        <form action="${pageContext.request.contextPath}/user/register"
              method="post">

            <div class="mb-3">
                <label class="form-label fw-semibold">Username</label>
                <input type="text"
                       name="username"
                       class="form-control"
                       placeholder="Choose a username"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Password</label>
                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Create a password"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">First Name</label>
                <input type="text"
                       name="firstname"
                       class="form-control"
                       placeholder="Enter first name">
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Last Name</label>
                <input type="text"
                       name="lastName"
                       class="form-control"
                       placeholder="Enter last name">
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Contact</label>
                <input type="text"
                       name="contact"
                       class="form-control"
                       placeholder="Enter contact number">
            </div>

            <div class="mb-4">
                <label class="form-label fw-semibold">Email</label>
                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter email address">
            </div>

            <!-- ACTIONS -->
            <button type="submit" class="btn btn-success w-100 mb-2">
                Register
            </button>

            <a href="${pageContext.request.contextPath}/user/login"
               class="btn btn-outline-primary w-100 mb-2">
                Already have an account? Login
            </a>

            <a href="${pageContext.request.contextPath}/"
               class="btn btn-outline-secondary w-100">
                Back to Home
            </a>

        </form>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
