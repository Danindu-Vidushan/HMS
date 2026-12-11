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
    <title>Patient Form | HMS</title>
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

<main class="container py-4" style="max-width: 860px;">

    <%-- This one form is used for both Add and Edit. --%>
    <c:set var="editMode" value="${patient != null}"/>
    <h3 class="fw-bold mb-3">
        <c:choose>
            <c:when test="${editMode}">Update Patient #${patient.id}</c:when>
            <c:otherwise>Register New Patient</c:otherwise>
        </c:choose>
    </h3>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-4">
            <form action="${editMode ? 'updatePatient' : 'insertPatient'}" method="post">
                <%-- Show this red box if the server-side validation fails. --%>
                <c:if test="${param.error == 'invalid'}">
                    <div class="alert alert-danger py-2 small">
                        Please check your inputs: name, NIC (9 numbers + V/X or 12 numbers), age (0-130), phone and email must be correct.
                    </div>
                </c:if>

                <c:if test="${editMode}">
                    <input type="hidden" name="id" value="${patient.id}">
                </c:if>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Full Name *</label>
                        <input type="text" name="fullName" class="form-control" required
                               value="${patient.fullName}" placeholder="e.g. Dineth Perera"
                               minlength="3" maxlength="60" pattern="[A-Za-z .]{3,60}"
                               title="Use letters only (3 to 60 characters)">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">NIC Number *</label>
                        <input type="text" name="nic" class="form-control" required
                               value="${patient.nic}" placeholder="e.g. 200012345678"
                               maxlength="12" pattern="([0-9]{9}[vVxX]|[0-9]{12})"
                               title="Old NIC: 9 numbers + V or X. New NIC: 12 numbers.">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Gender *</label>
                        <select name="gender" class="form-select" required>
                            <c:forEach var="g" items="${['Male', 'Female', 'Other']}">
                                <option value="${g}" ${patient.gender == g ? 'selected' : ''}>${g}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Age *</label>
                        <input type="number" name="age" class="form-control" required min="0" max="130"
                               value="${patient.age}" placeholder="years">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Blood Group *</label>
                        <select name="bloodGroup" class="form-select" required>
                            <c:forEach var="bg" items="${bloodGroups}">
                                <option value="${bg}" ${patient.bloodGroup == bg ? 'selected' : ''}>${bg}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Phone Number *</label>
                        <input type="tel" name="phone" class="form-control" required
                               value="${patient.phone}" placeholder="e.g. +94 77 000 1111"
                               pattern="[0-9+\- ]{7,15}" title="7 to 15 numbers only">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control"
                               value="${patient.email}" placeholder="name@example.com" maxlength="60">
                    </div>

                    <div class="col-md-8">
                        <label class="form-label">Address *</label>
                        <input type="text" name="address" class="form-control" required
                               value="${patient.address}" placeholder="house no, street"
                               minlength="3" maxlength="120">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">City *</label>
                        <input type="text" name="city" class="form-control" required
                               value="${patient.city}" placeholder="e.g. Kandy"
                               minlength="2" maxlength="40" pattern="[A-Za-z ]{2,40}"
                               title="Use letters only">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Registered Date *</label>
                        <input type="date" name="registeredDate" class="form-control" required
                               value="${patient != null ? patient.registeredDate : today}">
                    </div>
                </div>

                <hr class="my-4">
                <button type="submit" class="btn btn-primary px-4">
                    <c:choose>
                        <c:when test="${editMode}">Save Changes</c:when>
                        <c:otherwise>Register Patient</c:otherwise>
                    </c:choose>
                </button>
                <a href="patients" class="btn btn-outline-secondary px-4">Cancel</a>
            </form>
        </div>
    </div>

</main>

 <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light mb-0">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
