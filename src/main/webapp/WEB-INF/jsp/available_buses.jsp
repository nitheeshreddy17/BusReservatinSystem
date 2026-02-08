<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4">

    <div class="card shadow-lg p-4">

        <h3 class="text-primary mb-4 text-center">
            Available Buses
        </h3>

        <div class="table-responsive">

            <table class="table table-bordered table-hover align-middle mb-0">
                <thead class="table-dark text-center">
                    <tr>
                        <th>Name</th>
                        <th>Type</th>
                        <th>Driver</th>
                        <th>Available Seats</th>
                        <th>Price</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody class="text-center">

                    <!-- BUSES FOUND -->
                    <c:if test="${not empty buses}">
                        <c:forEach var="bus" items="${buses}">
                            <tr>
                                <td>${bus.busName}</td>
                                <td>${bus.busType}</td>
                                <td>${bus.driverName}</td>
                                <td>${bus.availableSeats}</td>
                                <td>${bus.price}</td>
                                <td>
                                    <!-- Redirect to Book Ticket page -->
                                    <a href="${pageContext.request.contextPath}/reservations/book?busId=${bus.busId}"
                                       class="btn btn-success btn-sm">
                                        Book
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:if>

                    <!-- EMPTY STATE -->
                    <c:if test="${empty buses}">
                        <tr>
                            <td colspan="6" class="text-center text-muted">
                                No buses available for this route
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>

        </div>

        <!-- FOOTER -->
        <div class="mt-3">
            <a href="${pageContext.request.contextPath}/buses/search"
               class="btn btn-outline-secondary">
                Back to Search
            </a>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
