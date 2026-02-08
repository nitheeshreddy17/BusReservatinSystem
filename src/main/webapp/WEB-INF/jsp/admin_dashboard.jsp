<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

		<div class="card shadow-lg p-4">

			<h3 class="text-center text-danger mb-4">Admin Dashboard</h3>

			<div class="row text-center">

				<div class="col-md-4 mb-3">
					<a href="${pageContext.request.contextPath}/admin/routes"
						class="btn btn-outline-primary w-100"> Manage Routes </a>
				</div>

				<div class="col-md-4 mb-3">
					<a href="${pageContext.request.contextPath}/admin/buses"
						class="btn btn-outline-success w-100"> Manage Buses </a>
				</div>

				<div class="col-md-4 mb-3">
					<form action="${pageContext.request.contextPath}/admin/logout"
						method="post">
						<button type="submit" class="btn btn-outline-danger w-100">
							Logout</button>
					</form>
				</div>

			</div>

		</div>

	</div>

</body>
</html>
