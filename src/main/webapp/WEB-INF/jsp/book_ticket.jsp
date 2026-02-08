<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<div class="container d-flex justify-content-center align-items-center"
     style="min-height: 80vh;">

    <div class="card shadow-lg p-4" style="width: 420px;">

        <h3 class="mb-4 text-center text-primary">Book Ticket</h3>

        <!-- 🔴 ERROR ALERT (render ONLY when error has content) -->
        <c:if test="${error ne null && error ne ''}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/reservations/book"
              method="post">

            <!-- ✅ Hidden Bus ID -->
            <input type="hidden" name="bus.busId" value="${busId}" />

            <div class="mb-3">
                <label class="form-label fw-semibold">Number of Seats</label>
                <input type="number"
                       name="seatsRequested"
                       class="form-control"
                       min="1"
                       placeholder="Enter seats"
                       required>
            </div>

            <button type="submit" class="btn btn-success w-100 mb-2">
                Confirm Booking
            </button>

            <a href="${pageContext.request.contextPath}/buses/search"
               class="btn btn-outline-secondary w-100">
                Back to Search
            </a>
        </form>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
