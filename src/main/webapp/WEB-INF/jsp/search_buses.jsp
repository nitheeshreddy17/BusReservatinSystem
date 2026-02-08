<%@ page contentType="text/html; charset=UTF-8"%>

<jsp:include page="/WEB-INF/jsp/common/header.jsp"/>

<!-- PAGE CONTENT -->
<div class="container mt-4">

    <div class="row justify-content-center">
        <div class="col-12 col-sm-10 col-md-8 col-lg-6">

            <div class="card shadow-lg p-4">

                <h3 class="text-primary text-center mb-4">
                    Search Buses
                </h3>

                <form action="${pageContext.request.contextPath}/buses/results"
                      method="get">

                    <!-- FROM -->
                    <div class="mb-3 position-relative">
                        <label class="form-label fw-semibold">From</label>
                        <input type="text"
                               id="from"
                               name="from"
                               class="form-control"
                               autocomplete="off"
                               placeholder="Enter starting location"
                               required>
                        <div id="fromSuggestions"
                             class="list-group position-absolute w-100"
                             style="z-index: 1000;"></div>
                    </div>

                    <!-- TO -->
                    <div class="mb-4 position-relative">
                        <label class="form-label fw-semibold">To</label>
                        <input type="text"
                               id="to"
                               name="to"
                               class="form-control"
                               autocomplete="off"
                               placeholder="Enter destination"
                               required>
                        <div id="toSuggestions"
                             class="list-group position-absolute w-100"
                             style="z-index: 1000;"></div>
                    </div>

                    <!-- ACTIONS -->
                    <div class="d-flex flex-wrap gap-2">
                        <button type="submit"
                                class="btn btn-primary flex-fill">
                            Search
                        </button>

                        <a href="${pageContext.request.contextPath}/user/dashboard"
                           class="btn btn-outline-secondary flex-fill">
                            Back
                        </a>
                    </div>

                </form>

            </div>
        </div>
    </div>

</div>

<script>
function setupAutocomplete(inputId, suggestionBoxId) {
    const input = document.getElementById(inputId);
    const box = document.getElementById(suggestionBoxId);

    input.addEventListener("keyup", function () {
        const value = this.value.trim();
        box.innerHTML = "";

        if (value.length < 1) return;

        fetch("${pageContext.request.contextPath}/routes/suggestions?keyword=" + value)
            .then(res => {
                if (!res.ok) throw new Error("HTTP " + res.status);
                return res.json();
            })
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
            .catch(err => {
                console.error("Autocomplete error:", err);
            });
    });
}

setupAutocomplete("from", "fromSuggestions");
setupAutocomplete("to", "toSuggestions");
</script>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
