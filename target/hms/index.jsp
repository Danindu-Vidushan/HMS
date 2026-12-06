<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Homepage</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <header class="navbar navbar-dark bg-primary px-3">
        <div>
            <a href="./index.jsp" class="navbar-brand fw-bold">HMS</a>
        </div>

        <ul class="navbar-nav">
            <li class="nav-item">
                <a href="./login.jsp" class="nav-link text-white fw-semibold">Login</a>
            </li>
        </ul>
    </header>

    <main style="margin-top:8%" class="container"> 
        <h1 class="text-center">Welcome to the Hospital Management System</h1>
        <p class="text-center">this is a simple hospital management system that allows users to manage patient records, appointments, and other hospital-related information.Users can register and log in to the system to access their personalized dashboard, where they can view and manage their appointments, medical history, and other relevant information.The system also allows hospital staff to manage patient records, appointments, and other hospital-related information, making it easier to provide quality care to patients.Overall, this hospital management system is a useful tool for both patients and hospital staff, providing a convenient and efficient way to manage hospital-related information.</p>
        <div class="text-center mt-4">
            <a href="./login.jsp" class="btn btn-primary">Go to Doctor Panel</a>
        </div>
    </main>

    <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light mb-0">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>
</body>
</html>
