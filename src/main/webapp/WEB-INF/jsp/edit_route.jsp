<%@ page contentType="text/html; charset=UTF-8"%>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4 d-flex justify-content-center">

    <div class="card shadow-lg p-4" style="max-width: 500px; width: 100%;">

        <h3 class="mb-4 text-center text-primary">Edit Route</h3>

        <form action="${pageContext.request.contextPath}/admin/routes/update/${route.routeId}"
              method="post">

            <div class="mb-3">
                <label class="form-label fw-semibold">From</label>
                <input type="text"
                       name="routeFrom"
                       class="form-control"
                       value="${route.routeFrom}"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">To</label>
                <input type="text"
                       name="routeTo"
                       class="form-control"
                       value="${route.routeTo}"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Distance (km)</label>
                <input type="number"
                       name="distance"
                       class="form-control"
                       value="${route.distance}"
                       min="1"
                       required>
            </div>

            <button type="submit" class="btn btn-primary w-100 mb-2">
                Update Route
            </button>

            <a href="${pageContext.request.contextPath}/admin/routes"
               class="btn btn-outline-secondary w-100">
                Back to Routes
            </a>

        </form>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
