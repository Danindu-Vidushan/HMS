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
<c:set var="activePage" value="appointments"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Appointment Form | HMS</title>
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

    <c:set var="editMode" value="${appointment != null}"/>
    <h3 class="fw-bold mb-3">
        <c:choose>
            <c:when test="${editMode}">Update Appointment #${appointment.id}</c:when>
            <c:otherwise>Book New Appointment</c:otherwise>
        </c:choose>
    </h3>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-4">
            <form action="${editMode ? 'updateAppointment' : 'insertAppointment'}" method="post">
                <%-- Show this red box if the server-side validation fails. --%>
                <c:if test="${param.error == 'invalid'}">
                    <div class="alert alert-danger py-2 small">
                        Please check your inputs: patient, doctor, date, time and reason are needed.
                    </div>
                </c:if>

                <c:if test="${editMode}">
                    <input type="hidden" name="id" value="${appointment.id}">
                </c:if>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Patient *</label>
                        <select name="patientId" class="form-select" required>
                            <c:forEach var="p" items="${patients}">
                                <option value="${p.id}" ${appointment.patientId == p.id ? 'selected' : ''}>
                                    #${p.id} &mdash; ${p.fullName} (${p.nic})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Doctor *</label>
                        <select name="doctorId" class="form-select" required>
                            <c:forEach var="d" items="${doctors}">
                                <option value="${d.id}" ${appointment.doctorId == d.id ? 'selected' : ''}>
                                    ${d.fullName} &mdash; ${d.specialization}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Date *</label>
                        <input type="date" name="appointmentDate" class="form-control" required
                               value="${appointment != null ? appointment.appointmentDate : today}">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Time *</label>
                        <input type="time" name="appointmentTime" class="form-control" required
                               value="${appointment.appointmentTime}">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Status *</label>
                        <select name="status" class="form-select" required>
                            <c:forEach var="s" items="${appointmentStatuses}">
                                <option value="${s}" ${appointment.status == s ? 'selected' : ''}>${s}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-12">
                        <label class="form-label">Reason for Visit *</label>
                        <input type="text" name="reason" class="form-control" required
                               minlength="3" maxlength="100"
                               value="${appointment.reason}"
                               placeholder="e.g. Fever and cough review">
                    </div>
                </div>

                <hr class="my-4">
                <button type="submit" class="btn btn-primary px-4">
                    <c:choose>
                        <c:when test="${editMode}">Save Changes</c:when>
                        <c:otherwise>Book Appointment</c:otherwise>
                    </c:choose>
                </button>
                <a href="appointments" class="btn btn-outline-secondary px-4">Cancel</a>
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
