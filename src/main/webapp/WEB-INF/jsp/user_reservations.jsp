<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/common/header.jsp" />

<!-- PAGE CONTENT -->
<div class="container mt-4">

    <div class="card shadow-lg p-4">

        <!-- HEADER ROW -->
        <div
            class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
            <h3 class="text-primary mb-0">My Reservations</h3>

            <a href="${pageContext.request.contextPath}/user/dashboard"
               class="btn btn-outline-secondary">
                Back to Dashboard
            </a>
        </div>

        <!-- RESPONSIVE TABLE -->
        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle mb-0">
                <thead class="table-dark text-center">
                    <tr>
                        <th>ID</th>
                        <th>Journey</th>
                        <th>Bus</th>
                        <th>Seats</th>
                        <th>Status</th>
                        <th>Action</th>
                        <th>Feedback</th>
                    </tr>
                </thead>

                <tbody class="text-center">

                    <c:forEach var="reservation" items="${reservations}">
                        <tr>
                            <td>${reservation.reservationId}</td>

                            <!-- JOURNEY -->
                            <td class="fw-semibold text-primary">
                                ${reservation.bus.route.routeFrom}
                                <span class="mx-1">→</span>
                                ${reservation.bus.route.routeTo}
                            </td>

                            <!-- BUS -->
                            <td>${reservation.bus.busName}</td>

                            <!-- SEATS -->
                            <td>${reservation.seatsRequested}</td>

                            <!-- STATUS -->
                            <td>
                                <c:choose>
                                    <c:when test="${reservation.reservationStatus == 'CONFIRMED'}">
                                        <span class="badge bg-success">CONFIRMED</span>
                                    </c:when>

                                    <c:when test="${reservation.reservationStatus == 'CANCELLED'}">
                                        <span class="badge bg-secondary">CANCELLED</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark">
                                            ${reservation.reservationStatus}
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <!-- ACTION -->
                            <td>
                                <c:if test="${reservation.reservationStatus == 'CONFIRMED'}">
                                    <form
                                        action="${pageContext.request.contextPath}/reservations/cancel/${reservation.reservationId}"
                                        method="post" style="display:inline;">
                                        <button type="submit"
                                                class="btn btn-sm btn-danger"
                                                onclick="return confirm('Cancel this reservation?');">
                                            Cancel
                                        </button>
                                    </form>
                                </c:if>
                            </td>

                            <!-- FEEDBACK -->
                            <td>
                                <!-- Journey not completed -->
                                <c:if test="${!reservation.journeyEnded}">
                                    <span class="text-muted small">
                                        Feedback available after journey
                                    </span>
                                </c:if>

                                <!-- Journey completed but feedback not given -->
                                <c:if test="${reservation.journeyEnded && reservation.feedback == null}">
                                    <a href="${pageContext.request.contextPath}/feedback/${reservation.reservationId}"
                                       class="btn btn-sm btn-outline-primary">
                                        Give Feedback
                                    </a>
                                </c:if>

                                <!-- Feedback already submitted -->
                                <c:if test="${reservation.feedback != null}">
                                    <span class="badge bg-success">
                                        Feedback Submitted
                                    </span>
                                </c:if>
                            </td>

                        </tr>
                    </c:forEach>

                    <!-- EMPTY STATE -->
                    <c:if test="${empty reservations}">
                        <tr>
                            <td colspan="7" class="text-muted text-center">
                                No reservations found
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>
        </div>

    </div>
</div>

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>
</body>
</html>
