<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4">

    <div class="card shadow-lg p-4">

		<!-- HEADER ROW -->
		<div
			class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
			<h3 class="text-primary mb-0">All Routes</h3>

			<div>
				<a href="${pageContext.request.contextPath}/admin/routes/add"
					class="btn btn-primary me-2 mb-1"> Add New Route </a> <a
					href="${pageContext.request.contextPath}/admin/dashboard"
					class="btn btn-outline-secondary mb-1"> Back to Dashboard </a>
			</div>
		</div>


		<!-- ROUTES TABLE -->
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark text-center">
                <tr>
                    <th>ID</th>
                    <th>From</th>
                    <th>To</th>
                    <th>Distance (km)</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody class="text-center">
                <c:forEach var="route" items="${routes}">
                    <tr>
                        <td>${route.routeId}</td>
                        <td>${route.routeFrom}</td>
                        <td>${route.routeTo}</td>
                        <td>${route.distance}</td>
                        <td>
                            <a class="btn btn-sm btn-warning me-1"
                               href="${pageContext.request.contextPath}/admin/routes/edit/${route.routeId}">
                                Edit
                            </a>

                            <a class="btn btn-sm btn-danger"
                               href="${pageContext.request.contextPath}/admin/routes/delete/${route.routeId}"
                               onclick="return confirm('Are you sure you want to delete this route?');">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>

                <!-- EMPTY STATE -->
                <c:if test="${empty routes}">
                    <tr>
                        <td colspan="5" class="text-muted text-center">
                            No routes found
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>

       

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
