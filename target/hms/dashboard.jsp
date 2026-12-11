<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    // If the user did not login, go back to the login page.
    // This stops people from opening this page directly from the URL.
    if (session == null || session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
%>
<c:set var="activePage" value="dashboard"/>
<fmt:setLocale value="en_US"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard | HMS</title>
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

    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
        <div>
            <h3 class="fw-bold mb-0">Galle General Hospital &mdash; Dashboard</h3>
            <span class="text-muted small">Live statistics computed from the .txt database &mdash; ${today}</span>
        </div>
        <div class="btn-group">
            <a href="patientForm" class="btn btn-primary btn-sm">+ Patient</a>
            <a href="appointmentForm" class="btn btn-outline-primary btn-sm">+ Appointment</a>
            <a href="admissionForm" class="btn btn-outline-primary btn-sm">+ Admission</a>
            <a href="billForm" class="btn btn-outline-primary btn-sm">+ Bill</a>
        </div>
    </div>

    <!-- Small cards with the main numbers -->
    <div class="row g-3 mb-4">
        <div class="col-6 col-md-4 col-xl-2">
            <div class="card border-0 shadow-sm text-center">
                <div class="card-body py-3">
                    <div class="fs-3 fw-bold text-primary">${patients.size()}</div>
                    <div class="small text-muted">Registered Patients</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="card border-0 shadow-sm text-center">
                <div class="card-body py-3">
                    <div class="fs-3 fw-bold text-info">${todayCount}</div>
                    <div class="small text-muted">Appointments Today</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="card border-0 shadow-sm text-center">
                <div class="card-body py-3">
                    <div class="fs-3 fw-bold text-warning">${pendingCount}</div>
                    <div class="small text-muted">Pending Appointments</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="card border-0 shadow-sm text-center">
                <div class="card-body py-3">
                    <div class="fs-3 fw-bold text-danger">${admittedCount}</div>
                    <div class="small text-muted">Patients In Wards</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="card border-0 shadow-sm text-center">
                <div class="card-body py-3">
                    <div class="fs-5 fw-bold text-success">Rs. <fmt:formatNumber value="${totalPaid}" pattern="#,##0.00"/></div>
                    <div class="small text-muted">Collected (Paid)</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="card border-0 shadow-sm text-center">
                <div class="card-body py-3">
                    <div class="fs-5 fw-bold text-secondary">Rs. <fmt:formatNumber value="${totalUnpaid}" pattern="#,##0.00"/></div>
                    <div class="small text-muted">Outstanding (Unpaid)</div>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-3">
        <!-- Table of today's appointments -->
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-white fw-semibold">Today's Appointments (${today})</div>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0 small">
                        <thead class="table-light">
                        <tr><th>Time</th><th>Patient</th><th>Doctor</th><th>Reason</th><th>Status</th></tr>
                        </thead>
                        <tbody>
                        <c:forEach var="a" items="${appointments}">
                            <c:if test="${a.appointmentDate == today}">
                                <tr>
                                    <td>${a.appointmentTime}</td>
                                    <td>${patientNames[a.patientId]}</td>
                                    <td>${doctorNames[a.doctorId]}</td>
                                    <td>${a.reason}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${a.status == 'PENDING'}"><span class="badge text-bg-warning">PENDING</span></c:when>
                                            <c:when test="${a.status == 'COMPLETED'}"><span class="badge text-bg-success">COMPLETED</span></c:when>
                                            <c:otherwise><span class="badge text-bg-secondary">CANCELLED</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Patients who are in the wards now -->
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-white fw-semibold">Current In-Patients (Wards)</div>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0 small">
                        <thead class="table-light">
                        <tr><th>Patient</th><th>Ward</th><th>Room</th><th>Since</th><th>Notes</th></tr>
                        </thead>
                        <tbody>
                        <c:forEach var="m" items="${admissions}">
                            <c:if test="${m.status == 'ADMITTED'}">
                                <tr>
                                    <td>${patientNames[m.patientId]}</td>
                                    <td>${m.ward}</td>
                                    <td>${m.roomNo}</td>
                                    <td>${m.admissionDate}</td>
                                    <td>${m.notes}</td>
                                </tr>
                            </c:if>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Last few bills -->
    <div class="card border-0 shadow-sm mt-3">
        <div class="card-header bg-white fw-semibold">Latest Bills</div>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0 small">
                <thead class="table-light">
                <tr><th>#</th><th>Patient</th><th>Description</th><th>Amount</th><th>Date</th><th>Method</th><th>Status</th></tr>
                </thead>
                <tbody>
                <c:forEach var="b" items="${bills}" varStatus="st">
                    <tr>
                        <td>${b.id}</td>
                        <td>${patientNames[b.patientId]}</td>
                        <td>${b.description}</td>
                        <td>Rs. <fmt:formatNumber value="${b.amount}" pattern="#,##0.00"/></td>
                        <td>${b.billDate}</td>
                        <td>${b.paymentMethod}</td>
                        <td>
                            <c:choose>
                                <c:when test="${b.status == 'PAID'}"><span class="badge text-bg-success">PAID</span></c:when>
                                <c:otherwise><span class="badge text-bg-danger">UNPAID</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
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
