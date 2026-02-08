<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4 d-flex justify-content-center">

    <div class="card shadow-lg p-4" style="max-width: 550px; width: 100%;">

        <h3 class="mb-4 text-center text-primary">Add Bus</h3>

        <form action="${pageContext.request.contextPath}/admin/buses/save"
              method="post">

            <div class="mb-3">
                <label class="form-label fw-semibold">Bus Name</label>
                <input type="text"
                       name="busName"
                       class="form-control"
                       placeholder="Enter bus name"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Bus Type</label>
                <input type="text"
                       name="busType"
                       class="form-control"
                       placeholder="AC / Non-AC / Sleeper"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Driver Name</label>
                <input type="text"
                       name="driverName"
                       class="form-control"
                       placeholder="Enter driver name"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Total Seats</label>
                <input type="number"
                       name="seats"
                       class="form-control"
                       min="1"
                       placeholder="Enter total seats"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Price</label>
                <input type="number"
                       name="price"
                       class="form-control"
                       min="1"
                       placeholder="Enter ticket price"
                       required>
            </div>

            <div class="mb-4">
                <label class="form-label fw-semibold">Route</label>
                <select name="route.routeId"
                        class="form-select"
                        required>
                    <option value="">Select Route</option>
                    <c:forEach var="route" items="${routes}">
                        <option value="${route.routeId}">
                            ${route.routeFrom} → ${route.routeTo}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <!-- ACTIONS -->
            <button type="submit" class="btn btn-success w-100 mb-2">
                Save Bus
            </button>

            <a href="${pageContext.request.contextPath}/admin/buses"
               class="btn btn-outline-secondary w-100">
                Back to Buses
            </a>

        </form>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
