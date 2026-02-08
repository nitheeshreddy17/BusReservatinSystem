<%@ page contentType="text/html; charset=UTF-8"%>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4">

    <div class="row justify-content-center">
        <div class="col-12 col-sm-10 col-md-6 col-lg-5">

            <div class="card shadow-lg p-4">

                <h3 class="text-primary mb-4 text-center">
                    Welcome
                </h3>

                <!-- ACTIONS -->
                <div class="d-grid gap-3">

                    <!-- Search Buses -->
                    <a href="${pageContext.request.contextPath}/buses/search"
                       class="btn btn-outline-primary btn-lg">
                        Search Buses
                    </a>

                    <!-- My Reservations -->
                    <a href="${pageContext.request.contextPath}/reservations"
                       class="btn btn-outline-success btn-lg">
                        My Bookings
                    </a> 
                    
                    <!-- Feedback -->
					<a href="${pageContext.request.contextPath}/reservations"
						class="btn btn-outline-success btn-lg">
						Feedback </a>



					<!-- Logout -->
                    <form action="${pageContext.request.contextPath}/user/logout"
                          method="post">
                        <button type="submit"
                                class="btn btn-outline-danger btn-lg w-100">
                            Logout
                        </button>
                    </form>

                </div>

            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
