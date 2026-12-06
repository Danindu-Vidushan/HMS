<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Insert Patient</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <header class="navbar navbar-dark bg-primary">
        <div>
            <a href="./index.jsp" class="navbar-brand mx-2">HMS</a>
        </div>

        <ul class="navbar-nav">
            <li class="nav-item">
                <a href="./login.jsp" class="nav-link">Login</a>
            </li>
        </ul>
    </header>

    <main style="margin-top: 2%" class="mx-5">
        <div class="container">
            <h1 class="text-center">Insert Patient</h1>

            <form class="w-50 mx-auto" action="insertPatient">
                <div class="form-outline mb-4">
                    <label class="form-lable">Patient ID</label>
                    <input type ="text" class="form-control border-primary" name="pid" placeholder="Enter patient id..">
                </div>
                <div class="form-outline mb-4">
                    <label class="form-lable">Patient Name</label>
                    <input type ="text" class="form-control border-primary" name="pname" placeholder="Enter patient name..">
                </div>
                <div class="form-outline mb-4">
                    <label class="form-lable">Patient Age</label>
                    <input type ="number" class="form-control border-primary" name="page" placeholder="Enter patient age..">
                </div>
                <div class="form-outline mb-4">
                    <label class="form-lable">Patient Gender</label>
                    <select class="form-select border-primary" name="pgender">
                        <option value="">Select gender</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                <div class="form-outline mb-4">
                    <label class="form-lable">Patient Address</label>
                    <input type ="text" class="form-control border-primary" name="paddress" placeholder="Enter patient address..">
                </div>
                <div class="form-outline mb-4">
                    <label class="form-lable">Patient Contact</label>
                    <input type ="text" class="form-control border-primary" name="pcontact" placeholder="Enter patient contact..">
                </div>

                <input type="submit" class="btn btn-primary" value="Insert Patient">
            </form>

    </main>
    <footer class="fixed-bottom bg-primary text-center text-light py-3">
        <p class="text-cenbter">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>
</body>
</html>
