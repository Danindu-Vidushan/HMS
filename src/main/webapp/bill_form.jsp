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
<c:set var="activePage" value="billing"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bill Form | HMS</title>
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

    <c:set var="editMode" value="${bill != null}"/>
    <h3 class="fw-bold mb-3">
        <c:choose>
            <c:when test="${editMode}">Update Bill #${bill.id}</c:when>
            <c:otherwise>Create New Bill</c:otherwise>
        </c:choose>
    </h3>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-4">
            <form action="${editMode ? 'updateBill' : 'insertBill'}" method="post">
                <%-- Show this red box if the server-side validation fails. --%>
                <c:if test="${param.error == 'invalid'}">
                    <div class="alert alert-danger py-2 small">
                        Please check your inputs: patient, description, amount (more than 0) and bill date are needed.
                    </div>
                </c:if>

                <c:if test="${editMode}">
                    <input type="hidden" name="id" value="${bill.id}">
                </c:if>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Patient *</label>
                        <select name="patientId" class="form-select" required>
                            <c:forEach var="p" items="${patients}">
                                <option value="${p.id}" ${bill.patientId == p.id ? 'selected' : ''}>
                                    #${p.id} &mdash; ${p.fullName} (${p.nic})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Bill Date *</label>
                        <input type="date" name="billDate" class="form-control" required
                               value="${bill != null ? bill.billDate : today}">
                    </div>

                    <div class="col-12">
                        <label class="form-label">Description *</label>
                        <input type="text" name="description" class="form-control" required
                               minlength="3" maxlength="120"
                               value="${bill.description}"
                               placeholder="e.g. Cardiology consultation + ECG">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Amount (Rs.) *</label>
                        <input type="number" name="amount" class="form-control" required
                               min="0.01" step="0.01" value="${bill.amount}" placeholder="0.00">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Payment Method *</label>
                        <select name="paymentMethod" class="form-select" required>
                            <c:forEach var="pm" items="${paymentMethods}">
                                <option value="${pm}" ${bill.paymentMethod == pm ? 'selected' : ''}>${pm}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Status *</label>
                        <select name="status" class="form-select" required>
                            <option value="UNPAID" ${bill.status == 'UNPAID' ? 'selected' : ''}>UNPAID</option>
                            <option value="PAID" ${bill.status == 'PAID' ? 'selected' : ''}>PAID</option>
                        </select>
                    </div>
                </div>

                <hr class="my-4">
                <button type="submit" class="btn btn-primary px-4">
                    <c:choose>
                        <c:when test="${editMode}">Save Changes</c:when>
                        <c:otherwise>Create Bill</c:otherwise>
                    </c:choose>
                </button>
                <a href="billing" class="btn btn-outline-secondary px-4">Cancel</a>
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
