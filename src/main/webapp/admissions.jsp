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
<c:set var="activePage" value="admissions"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Ward Admissions | HMS</title>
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
        <h3 class="fw-bold mb-0">Ward Admissions (In-Patients)</h3>
        <a href="admissionForm" class="btn btn-primary btn-sm">+ Admit Patient</a>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover table-striped align-middle mb-0 small">
                <thead class="table-dark">
                <tr>
                    <th>ID</th><th>Patient</th><th>Ward</th><th>Room</th>
                    <th>Admitted</th><th>Discharged</th><th>Status</th><th>Clinical Notes</th>
                    <th class="text-end">Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="m" items="${admissions}">
                    <tr>
                        <td>${m.id}</td>
                        <td class="fw-semibold">${patientNames[m.patientId]}</td>
                        <td>${m.ward}</td>
                        <td>${m.roomNo}</td>
                        <td>${m.admissionDate}</td>
                        <td>${empty m.dischargeDate ? '&mdash;' : m.dischargeDate}</td>
                        <td>
                            <c:choose>
                                <c:when test="${m.status == 'ADMITTED'}"><span class="badge text-bg-danger">ADMITTED</span></c:when>
                                <c:otherwise><span class="badge text-bg-success">DISCHARGED</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td>${m.notes}</td>
                        <td class="text-end text-nowrap">
                            <c:if test="${m.status == 'ADMITTED'}">
                                <form action="dischargePatient" method="post" class="d-inline"
                                      onsubmit="return confirm('Discharge ${patientNames[m.patientId]} today?');">
                                    <input type="hidden" name="id" value="${m.id}">
                                    <button class="btn btn-outline-success btn-sm">Discharge</button>
                                </form>
                            </c:if>
                            <a href="admissionForm?id=${m.id}" class="btn btn-outline-primary btn-sm">Update</a>
                            <form action="deleteAdmission" method="post" class="d-inline"
                                  onsubmit="return confirm('Delete admission record #${m.id}?');">
                                <input type="hidden" name="id" value="${m.id}">
                                <button class="btn btn-outline-danger btn-sm">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${admissions.isEmpty()}">
                    <tr><td colspan="9" class="text-center text-muted py-4">No admission records yet.</td></tr>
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
