<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Update Patient</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <!-- Navigation Bar -->
    <header class="navbar navbar-dark bg-primary px-3">
        <div>
            <a href="./index.jsp" class="navbar-brand fw-bold">HMS</a>
            <a href="dashboard" class="navbar-brand text-warning fs-6">Back to Dashboard</a>
        </div>
        <ul class="navbar-nav">
            <li>
                <a href="logout" class="btn btn-light btn-sm fw-semibold">Doctor Logout</a>
            </li>
        </ul>
    </header>

    <!-- Update Patient Form -->
    <main style="margin-top:2%; margin-bottom:5%" class="container">
        <div class="col-md-6 mx-auto card shadow-sm p-4 border-primary">
            <form action="updatePatient" method="post">
                <h3 class="mb-3 text-primary">Update Patient</h3>

                <!-- Hidden input holds Patient ID so Servlet knows which record to update -->
                <input type="hidden" name="uid" value="<c:out value='${pt.id}'/>">

                <div class="mb-3">
                    <label class="form-label fw-semibold">Name</label>
                    <input type="text" name="uname" class="form-control border-primary"
                           value="<c:out value='${pt.name}'/>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">Age</label>
                    <input type="number" name="uage" min="0" max="130"
                           class="form-control border-primary"
                           value="<c:out value='${pt.age}'/>" required>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Gender</label>
                    <input type="text" name="ugender" class="form-control border-primary"
                           value="<c:out value='${pt.gender}'/>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">Address</label>
                    <input type="text" name="uaddress" class="form-control border-primary"
                           value="<c:out value='${pt.address}'/>" required>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Phone Number</label>
                    <input type="text" name="uphone" class="form-control border-primary"
                           value="<c:out value='${pt.phoneNumber}'/>" required>
                </div>

                <div class="d-grid">
                    <input type="submit" class="btn btn-warning fw-semibold" value="Update Patient">
                </div>
            </form>
        </div>
    </main>

    <!-- Footer -->
    <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light mb-0">2026 &copy; Hospital Management System (Text File DB)</p>
    </footer>
</body>
</html>
