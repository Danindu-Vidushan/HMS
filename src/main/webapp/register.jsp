<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Doctor Register | HMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container" style="max-width: 520px; margin-top: 5vh; margin-bottom: 80px;">
    <div class="text-center mb-4">
        <span class="badge bg-danger fs-4 p-2">+</span>
        <h2 class="fw-bold mt-2">Galle General Hospital</h2>
        <p class="text-muted">Hospital Management System &mdash; New Doctor Registration</p>
    </div>

    <div class="card shadow-sm border-0">
        <div class="card-body p-4">

            <%-- Show a red box if something is wrong in the form. --%>
            <c:if test="${param.error == 'empty'}">
                <div class="alert alert-danger py-2 small">
                    Please fill the full name, username and password boxes.
                </div>
            </c:if>
            <c:if test="${param.error == 'mismatch'}">
                <div class="alert alert-danger py-2 small">
                    The two passwords do not match. Please type them again.
                </div>
            </c:if>
            <c:if test="${param.error == 'invalid'}">
                <div class="alert alert-danger py-2 small">
                    Please check your inputs: username must be 3-20 letters/numbers,
                    password must be at least 6 characters, phone and email must be correct.
                </div>
            </c:if>
            <c:if test="${param.error == 'taken'}">
                <div class="alert alert-danger py-2 small">
                    This username is already used. Please try another username.
                </div>
            </c:if>

            <%-- This form goes to the /registerDoctor path in HMSController. --%>
            <form action="registerDoctor" method="post">
                <div class="mb-3">
                    <label class="form-label">Full name</label>
                    <input type="text" name="fullName" class="form-control"
                           placeholder="e.g. Dr. Nimal Perera" required autofocus
                           minlength="3" maxlength="60" pattern="[A-Za-z .]{3,60}"
                           title="Use letters only (3 to 60 characters)">
                </div>
                <div class="mb-3">
                    <label class="form-label">Specialization</label>
                    <input type="text" name="specialization" class="form-control"
                           placeholder="e.g. General Medicine, Cardiology" maxlength="60">
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Phone</label>
                        <input type="tel" name="phone" class="form-control"
                               placeholder="e.g. +94 77 123 4567"
                               pattern="[0-9+\- ]{7,15}" title="7 to 15 numbers only">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control"
                               placeholder="e.g. nimal@hms.lk" maxlength="60">
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label">Username (for login)</label>
                    <input type="text" name="username" class="form-control"
                           placeholder="e.g. nimal" required minlength="3" maxlength="20"
                           pattern="[A-Za-z0-9_]{3,20}" autocomplete="username"
                           title="3 to 20 characters. Letters, numbers and _ only">
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Password</label>
                        <div class="input-group">
                            <input type="password" id="regPw" name="password" class="form-control"
                                   required minlength="6" autocomplete="new-password">
                            <button class="btn btn-outline-secondary" type="button" title="Show / hide password"
                                    onclick="showHide('regPw', this)"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg></button>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Type password again</label>
                        <div class="input-group">
                            <input type="password" id="regPw2" name="confirmPassword" class="form-control"
                                   required minlength="6" autocomplete="new-password">
                            <button class="btn btn-outline-secondary" type="button" title="Show / hide password"
                                    onclick="showHide('regPw2', this)"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg></button>
                        </div>
                    </div>
                </div>
                <button type="submit" class="btn btn-success w-100">Register</button>
            </form>

            <hr>
            <p class="small text-muted mb-0">
                Already have an account?
                <a href="login.jsp" class="text-decoration-none">Login here</a>
            </p>
        </div>
    </div>

    <p class="text-center mt-3">
        <a href="./" class="small text-decoration-none">&larr; Back to homepage</a>
    </p>
</div>

 <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light mb-0">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>
<script>
    // The two eye pictures, ready to put inside the button.
    var eyePic = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>';
    var eyeOffPic = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path><line x1="1" y1="1" x2="23" y2="23"></line></svg>';

    // Click the eye: password becomes readable and the eye gets a slash line.
    // Click again: password hides as dots and the normal eye comes back.
    function showHide(id, btn) {
        var x = document.getElementById(id);
        if (x.type === "password") {
            x.type = "text";
            btn.innerHTML = eyeOffPic;
        } else {
            x.type = "password";
            btn.innerHTML = eyePic;
        }
    }
</script>
</body>
</html>
