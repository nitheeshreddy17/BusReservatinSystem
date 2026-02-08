<%@ page contentType="text/html; charset=UTF-8"%>
<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>
		<h3>Submit Feedback</h3>

		<div class="container mt-5 col-md-6">

			<h3 class="mb-4">Book Ticket</h3>

			<!-- 🔴 ERROR ALERT (A) -->
			<c:if test="${not empty error}">
				<div class="alert alert-danger alert-dismissible fade show"
					role="alert">
					${error}
					<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
				</div>
			</c:if>


			<form
				action="${pageContext.request.contextPath }/feedback/${reservationId}"
				method="post">

				<div class="mb-3">
					<label class="form-label">Driver rating(1-5)</label> <input
						type="number" name="driverRating" class="form-control" min="1"
						max="5" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Service rating(1-5)</label> <input
						type="number" name="serviceRating" class="form-control" min="1"
						max="5" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Overall rating(1-5)</label> <input
						type="number" name="overallRating" class="form-control" min="1"
						max="5" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Comments</label>
					<textarea name="comments" class="form-control" rows="3"></textarea>
				</div>

				<button type="submit" class="btn btn-success">Submit
					Feedback</button>

				<a href="${pageContext.request.contextPath }/reservations"
					class="btn tbn-secondary">Back</a>
			</form>
		</div>
		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	
</body>
</html>