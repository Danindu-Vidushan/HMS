<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Galle General Hospital | HMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">


<!-- Navbar (the menu at the top). This page is public, anyone can see it. -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="./">
            <span class="badge bg-danger me-1">+</span> Galle General Hospital
        </a>
        <a href="login.jsp" class="btn btn-outline-light btn-sm">Doctor Login</a>
    </div>
</nav>


<!-- Big heading part of the home page -->
<header class="py-5 bg-primary bg-gradient text-white text-center">
    <div class="container py-4">
        <h1 class="display-5 fw-bold">Hospital Management System</h1>
        <p class="lead col-lg-8 mx-auto">
            Dedicated to providing quality healthcare for our community. Easily manage
            patient care, doctor appointments, ward admissions, and hospital services in one place.
        </p>
        <a href="login.jsp" class="btn btn-light btn-lg mt-2 px-4">Doctor Login</a>
        <a href="register" class="btn btn-outline-light btn-lg mt-2 px-4 ms-2">Doctor Register</a>
    </div>
</header>


<!-- Cards of the main parts of the hospital -->
<main class="container py-5">
    <div class="row g-4">
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title text-primary">Patient Registry</h5>
                    <p class="card-text mb-0">Register new patients and quickly view their personal details,
                        contact information, and medical history.</p>
                </div>
            </div>
        </div>
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title text-primary">Appointments</h5>
                    <p class="card-text mb-0">Schedule and manage doctor consultations, check daily visit lists,
                        and easily update appointment statuses.</p>
                </div>
            </div>
        </div>
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title text-primary">Ward Admissions</h5>
                    <p class="card-text mb-0">Assign wards and rooms for admitted patients, record medical notes,
                        and manage patient discharges smoothly.</p>
                </div>
            </div>
        </div>
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title text-primary">Billing &amp; Payments</h5>
                    <p class="card-text mb-0">Prepare clear hospital bills, record patient payments,
                        and keep track of paid and pending invoices.</p>
                </div>
            </div>
        </div>
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title text-primary">Secure Doctor Login</h5>
                    <p class="card-text mb-0">Private access for registered doctors to safely review medical
                        records and manage daily patient care.</p>
                </div>
            </div>
        </div>
        <div class="col-md-6 col-lg-4">
            <div class="card h-100 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title text-primary">Medical Records</h5>
                    <p class="card-text mb-0">Well-organized digital records that keep doctors, wards,
                        and hospital departments connected every day.</p>
                </div>
            </div>
        </div>
    </div>
</main>


<!-- Footer (the bottom part of the page) -->
 <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light mb-0">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>