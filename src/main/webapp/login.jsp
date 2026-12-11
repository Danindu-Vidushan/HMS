<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Doctor Login | HMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container" style="max-width: 460px; margin-top: 8vh;">
    <div class="text-center mb-4">
        <span class="badge bg-danger fs-4 p-2">+</span>
        <h2 class="fw-bold mt-2">Galle General Hospital</h2>
        <p class="text-muted">Hospital Management System &mdash; Doctor Login</p>
    </div>

    <div class="card shadow-sm border-0">
        <div class="card-body p-4">

            <%-- Show this red box if the username or password is wrong. --%>
            <c:if test="${param.error == '1'}">
                <div class="alert alert-danger py-2 small">
                    Invalid username or password. Please try again.
                </div>
            </c:if>

            <%-- Show this green box after a new doctor registers. --%>
            <c:if test="${param.registered == '1'}">
                <div class="alert alert-success py-2 small">
                    Registration successful! Now login with your new username and password.
                </div>
            </c:if>

            <%-- We use POST here, so the password is not shown in the address bar. --%>
            <form action="loginDoctor" method="post">
                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <input type="text" name="un" class="form-control"
                           placeholder="Enter your username" required minlength="3"
                           maxlength="30" autocomplete="username" autofocus>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <div class="input-group">
                        <input type="password" id="loginPw" name="pw" class="form-control"
                               placeholder="Enter your password" required minlength="6"
                               autocomplete="current-password">
                        <button class="btn btn-outline-secondary" type="button" title="Show / hide password"
                                onclick="showHide('loginPw', this)"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg></button>
                    </div>
                </div>
                <button type="submit" class="btn btn-primary w-100">Login</button>
            </form>

            <%-- New doctors can make their own account from here. --%>
            <a href="register" class="btn btn-success w-100 mt-3">Create Account (New Doctor)</a>

            <hr>
            <p class="small text-muted mb-0">Login with your doctor account to continue.</p>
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
