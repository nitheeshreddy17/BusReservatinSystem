<%@ page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Bus Reservation System</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">
</head>

<body class="bg-light">

<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <a class="navbar-brand fw-bold" href="/">BusReserve</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
            data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
            <li class="nav-item"><a class="nav-link active" href="/">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="/buses/search">Buses</a></li>
            <li class="nav-item"><a class="nav-link" href="/reservations">Reservations</a></li>
        </ul>

        <div class="d-flex">
            <a href="/admin/login" class="nav-link text-light me-3">Admin Login</a>
            <a href="/user/login" class="nav-link text-light me-3">User Login</a>
            <a href="/user/register" class="nav-link text-light">Register</a>
        </div>
    </div>
</nav>

<!-- ================= HERO SECTION ================= -->
<div class="container d-flex justify-content-center align-items-center"
     style="min-height: 80vh;">

    <div class="card shadow-lg p-5 w-75 text-center">
        <h1 class="fw-bold mb-3">Bus Reservation System</h1>
        <p class="text-muted mb-4">
            Find your bus. Book your seat. Travel made easy.
        </p>

        <!-- SEARCH FORM -->
        <form action="${pageContext.request.contextPath}/buses/results" method="get">
            <div class="row g-3 justify-content-center">

                <!-- FROM -->
                <div class="col-md-4 position-relative">
                    <input type="text"
                           id="from"
                           name="from"
                           class="form-control"
                           autocomplete="off"
                           placeholder="From"
                           required>

                    <div id="fromSuggestions"
                         class="list-group position-absolute w-100"
                         style="top:100%; z-index:1000;"></div>
                </div>

                <!-- TO -->
                <div class="col-md-4 position-relative">
                    <input type="text"
                           id="to"
                           name="to"
                           class="form-control"
                           autocomplete="off"
                           placeholder="To"
                           required>

                    <div id="toSuggestions"
                         class="list-group position-absolute w-100"
                         style="top:100%; z-index:1000;"></div>
                </div>

                <!-- SEARCH -->
                <div class="col-md-2">
                    <button class="btn btn-primary w-100">
                        Search
                    </button>
                </div>

            </div>
        </form>
    </div>
</div>


<!-- ================= FOOTER ================= -->
<footer class="bg-dark text-light text-center py-3">
    © 2026 Bus Reservation System
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
function setupAutocomplete(inputId, suggestionBoxId) {
    const input = document.getElementById(inputId);
    const box = document.getElementById(suggestionBoxId);

    input.addEventListener("keyup", function () {
        const value = this.value.trim();
        box.innerHTML = "";

        if (value.length < 1) return;

        fetch("${pageContext.request.contextPath}/routes/suggestions?keyword=" + value)
            .then(res => res.json())
            .then(data => {
                data.forEach(item => {
                    const div = document.createElement("div");
                    div.className = "list-group-item list-group-item-action";
                    div.textContent = item;
                    div.onclick = () => {
                        input.value = item;
                        box.innerHTML = "";
                    };
                    box.appendChild(div);
                });
            })
            .catch(err => console.error(err));
    });
}

setupAutocomplete("from", "fromSuggestions");
setupAutocomplete("to", "toSuggestions");
</script>

</body>
</html>
