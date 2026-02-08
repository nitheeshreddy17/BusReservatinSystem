<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4">

    <div class="card shadow-lg p-4">

        <!-- HEADER ROW -->
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
            <h3 class="text-primary mb-0">All Buses</h3>

            <div>
                <a href="${pageContext.request.contextPath}/admin/buses/add"
                   class="btn btn-primary me-2 mb-1">
                    Add Bus
                </a>

                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="btn btn-outline-secondary mb-1">
                    Back to Dashboard
                </a>
            </div>
        </div>

        <!-- RESPONSIVE TABLE WRAPPER -->
        <div class="table-responsive">

            <table class="table table-bordered table-hover align-middle mb-0">
                <thead class="table-dark text-center">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Type</th>
                        <th>Driver</th>
                        <th>Total Seats</th>
                        <th>Available</th>
                        <th>Route</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody class="text-center">
                    <c:forEach var="bus" items="${buses}">
                        <tr>
                            <td>${bus.busId}</td>
                            <td>${bus.busName}</td>
                            <td>${bus.busType}</td>
                            <td>${bus.driverName}</td>
                            <td>${bus.seats}</td>
                            <td>${bus.availableSeats}</td>
                            <td>
                                ${bus.route.routeFrom}
                                →
                                ${bus.route.routeTo}
                            </td>
                            <td>
                                <a class="btn btn-sm btn-danger"
                                   href="${pageContext.request.contextPath}/admin/buses/delete/${bus.busId}"
                                   onclick="return confirm('Are you sure you want to delete this bus?');">
                                    Delete
                                </a>
                            </td>
                        </tr>
                    </c:forEach>

                    <!-- EMPTY STATE -->
                    <c:if test="${empty buses}">
                        <tr>
                            <td colspan="8" class="text-muted text-center">
                                No buses available
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
