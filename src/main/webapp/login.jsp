<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <header class="navbar navbar-dark bg-primary px-2">
        <div>
            <a href="./index.jsp" class="navbar-brand fw-bold">HMS</a>
        </div>
    </header>

    <main style="margin-top: 7%" class="container">
        <div class="col-md-4 mx-auto card shadow-sm p-4 border-primary">
            <h2 class="text-center mb-4 text-primary">Doctor Login</h2>

            <form action="loginDoctor" method="post">
                <div class="mb-3">
                    <label class="form-label fw-semibold">Username</label>
                    <input type="text" class="form-control border-primary" name="uname" placeholder="Enter your username.." required>
                </div>
                <div class="mb-4">
                    <label class="form-label fw-semibold">Password</label>
                    <input type="password" class="form-control border-primary" name="upass" placeholder="Enter your password.." required>
                </div>

                <div class="d-grid">
                    <input type="submit" class="btn btn-primary" value="login">
                </div>
            </form>
        </div>
    </main>

    <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>
</body>
</html>
