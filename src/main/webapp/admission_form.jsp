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
    <title>Admission Form | HMS</title>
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

    <c:set var="editMode" value="${admission != null}"/>
    <h3 class="fw-bold mb-3">
        <c:choose>
            <c:when test="${editMode}">Update Admission #${admission.id}</c:when>
            <c:otherwise>Admit Patient to Ward</c:otherwise>
        </c:choose>
    </h3>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-4">
            <form action="${editMode ? 'updateAdmission' : 'insertAdmission'}" method="post">
                <%-- Show this red box if the server-side validation fails. --%>
                <c:if test="${param.error == 'invalid'}">
                    <div class="alert alert-danger py-2 small">
                        Please check your inputs: patient, ward, room and admission date are needed. Discharge date cannot be before admission date.
                    </div>
                </c:if>

                <c:if test="${editMode}">
                    <input type="hidden" name="id" value="${admission.id}">
                </c:if>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Patient *</label>
                        <select name="patientId" class="form-select" required>
                            <c:forEach var="p" items="${patients}">
                                <option value="${p.id}" ${admission.patientId == p.id ? 'selected' : ''}>
                                    #${p.id} &mdash; ${p.fullName} (${p.nic})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Ward *</label>
                        <select name="ward" class="form-select" required>
                            <c:forEach var="w" items="${wards}">
                                <option value="${w}" ${admission.ward == w ? 'selected' : ''}>${w}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Room / Bed No *</label>
                        <input type="text" name="roomNo" class="form-control" required maxlength="10"
                               value="${admission.roomNo}" placeholder="e.g. 101">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Admission Date *</label>
                        <input type="date" name="admissionDate" class="form-control" required
                               value="${admission != null ? admission.admissionDate : today}">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Discharge Date</label>
                        <input type="date" name="dischargeDate" class="form-control"
                               value="${admission.dischargeDate}">
                        <div class="form-text">Leave empty while patient is in ward.</div>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Status *</label>
                        <select name="status" class="form-select" required>
                            <option value="ADMITTED" ${admission.status == 'ADMITTED' ? 'selected' : ''}>ADMITTED</option>
                            <option value="DISCHARGED" ${admission.status == 'DISCHARGED' ? 'selected' : ''}>DISCHARGED</option>
                        </select>
                    </div>
                    <div class="col-md-8">
                        <label class="form-label">Clinical Notes</label>
                        <input type="text" name="notes" class="form-control" maxlength="100"
                               value="${admission.notes}"
                               placeholder="e.g. Dengue fever monitoring">
                    </div>
                </div>

                <hr class="my-4">
                <button type="submit" class="btn btn-primary px-4">
                    <c:choose>
                        <c:when test="${editMode}">Save Changes</c:when>
                        <c:otherwise>Admit Patient</c:otherwise>
                    </c:choose>
                </button>
                <a href="admissions" class="btn btn-outline-secondary px-4">Cancel</a>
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
