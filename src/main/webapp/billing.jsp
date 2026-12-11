<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    // If the user did not login, go back to the login page.
    if (session == null || session.getAttribute("doctor") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
%>
<c:set var="activePage" value="billing"/>
<fmt:setLocale value="en_US"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Billing | HMS</title>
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
        <h3 class="fw-bold mb-0">Billing &amp; Payments</h3>
        <a href="billForm" class="btn btn-primary btn-sm">+ Create Bill</a>
    </div>

    <%-- Money boxes. The PAID total and UNPAID total come from HmsDAO. --%>
    <div class="row g-3 mb-3">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm bg-success bg-gradient text-white">
                <div class="card-body py-3">
                    <div class="small text-uppercase opacity-75">Collected (PAID)</div>
                    <div class="fs-4 fw-bold">Rs. <fmt:formatNumber value="${totalPaid}" pattern="#,##0.00"/></div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm bg-danger bg-gradient text-white">
                <div class="card-body py-3">
                    <div class="small text-uppercase opacity-75">Outstanding (UNPAID)</div>
                    <div class="fs-4 fw-bold">Rs. <fmt:formatNumber value="${totalUnpaid}" pattern="#,##0.00"/></div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm bg-dark bg-gradient text-white">
                <div class="card-body py-3">
                    <div class="small text-uppercase opacity-75">Total Billed</div>
                    <div class="fs-4 fw-bold">Rs. <fmt:formatNumber value="${totalPaid + totalUnpaid}" pattern="#,##0.00"/></div>
                </div>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover table-striped align-middle mb-0 small">
                <thead class="table-dark">
                <tr>
                    <th>Bill #</th><th>Patient</th><th>Description</th><th>Amount (Rs.)</th>
                    <th>Date</th><th>Payment Method</th><th>Status</th><th class="text-end">Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="b" items="${bills}">
                    <tr>
                        <td>${b.id}</td>
                        <td class="fw-semibold">${patientNames[b.patientId]}</td>
                        <td>${b.description}</td>
                        <td><fmt:formatNumber value="${b.amount}" pattern="#,##0.00"/></td>
                        <td>${b.billDate}</td>
                        <td>${b.paymentMethod}</td>
                        <td>
                            <c:choose>
                                <c:when test="${b.status == 'PAID'}"><span class="badge text-bg-success">PAID</span></c:when>
                                <c:otherwise><span class="badge text-bg-danger">UNPAID</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-end text-nowrap">
                            <c:if test="${b.status != 'PAID'}">
                                <form action="markPaid" method="post" class="d-inline">
                                    <input type="hidden" name="id" value="${b.id}">
                                    <button class="btn btn-outline-success btn-sm">Mark Paid</button>
                                </form>
                            </c:if>
                            <a href="billForm?id=${b.id}" class="btn btn-outline-primary btn-sm">Update</a>
                            <form action="deleteBill" method="post" class="d-inline"
                                  onsubmit="return confirm('Delete bill #${b.id}?');">
                                <input type="hidden" name="id" value="${b.id}">
                                <button class="btn btn-outline-danger btn-sm">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${bills.isEmpty()}">
                    <tr><td colspan="8" class="text-center text-muted py-4">No bills created yet.</td></tr>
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
