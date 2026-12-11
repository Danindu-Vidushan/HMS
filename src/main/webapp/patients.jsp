<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // If the user did not login, go back to the login page.
    if (session == null || session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
%>
<c:set var="activePage" value="patients"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Patients | HMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<!-- Navbar (the menu at the top of the page) -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold" href="dashboard">
            <span class="badge bg-danger me-1">+</span> Galle General Hospital
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#nav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="nav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link ${activePage == 'dashboard' ? 'active' : ''}" href="dashboard">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'patients' ? 'active' : ''}" href="patients">Patients</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'appointments' ? 'active' : ''}" href="appointments">Appointments</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'admissions' ? 'active' : ''}" href="admissions">Admissions</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'billing' ? 'active' : ''}" href="billing">Billing</a></li>
            </ul>
            <span class="navbar-text text-white me-3">${sessionScope.doctor.fullName}</span>
            <a href="logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<main class="container-fluid px-4 py-4">

    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
        <h3 class="fw-bold mb-0">Patient Registry</h3>
        <a href="patientForm" class="btn btn-primary btn-sm">+ Add New Patient</a>
    </div>

    <%-- Search box. We can search by name, NIC, city or phone number. --%>
    <form class="row g-2 mb-3" action="patients" method="get">
        <div class="col-md-5">
            <input type="text" name="q" value="${searchQuery}" class="form-control form-control-sm"
                   placeholder="Search by name, NIC, city or phone..." maxlength="50">
        </div>
        <div class="col-auto">
            <button class="btn btn-outline-secondary btn-sm" type="submit">Search</button>
            <a href="patients" class="btn btn-outline-secondary btn-sm">Clear</a>
        </div>
    </form>

    <div class="card border-0 shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover table-striped align-middle mb-0 small">
                <thead class="table-dark">
                <tr>
                    <th>ID</th><th>Full Name</th><th>NIC</th><th>Gender</th><th>Age</th>
                    <th>Phone</th><th>Email</th><th>Address</th><th>City</th>
                    <th>Blood</th><th>Registered</th><th class="text-end">Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="p" items="${patients}">
                    <tr>
                        <td>${p.id}</td>
                        <td class="fw-semibold">${p.fullName}</td>
                        <td>${p.nic}</td>
                        <td>${p.gender}</td>
                        <td>${p.age}</td>
                        <td>${p.phone}</td>
                        <td>${p.email}</td>
                        <td>${p.address}</td>
                        <td>${p.city}</td>
                        <td><span class="badge text-bg-danger">${p.bloodGroup}</span></td>
                        <td>${p.registeredDate}</td>
                        <td class="text-end text-nowrap">
                            <a href="patientForm?id=${p.id}" class="btn btn-outline-primary btn-sm">Update</a>
                            <form action="deletePatient" method="post" class="d-inline"
                                  onsubmit="return confirm('Delete patient ${p.fullName}? Appointments, admissions and bills of this patient will also be removed.');">
                                <input type="hidden" name="id" value="${p.id}">
                                <button class="btn btn-outline-danger btn-sm">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${patients.isEmpty()}">
                    <tr><td colspan="12" class="text-center text-muted py-4">No patient records found.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>

</main>

 <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light mb-0">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
