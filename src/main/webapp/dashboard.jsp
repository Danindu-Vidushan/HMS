<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <header class="navbar navbar-dark bg-primary px-3">
        <div>
            <a href="./index.jsp" class="navbar-brand fw-bold">HMS</a>
        </div>

        <ul class="navbar-nav">
            <li class="nav-item">
                <a href="logout" class="nav-link text-white fw-semibold">Logout</a>
            </li>
        </ul>
    </header>

    <main style="margin-top:2%; margin-bottom: 5%" class="mx-5"> 
        <div class="d-flex justify-content-between align-items-center mt-3">
            <h3 class="mb-0">Welcome to the Dashboard</h3>
            <a href="pInsert.jsp" class="btn btn-primary">Add Patient</a>
        </div>

        <table class="table table-bordered table-striped align-middle shadow-sm">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Age</th>
                    <th>Gender</th>
                    <th>Address</th>
                    <th>Phone Number</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="pts" items="${pts}">
                    <tr>
                        <td><c:out value="${pts.id}" /></td>
                        <td><c:out value="${pts.name}" /></td>
                        <td><c:out value="${pts.age}" /></td>
                        <td><c:out value="${pts.gender}" /></td>
                        <td><c:out value="${pts.address}" /></td>
                        <td><c:out value="${pts.phoneNumber}" /></td>
                        <td>
                            <a href="update?id=<c:out value='${pts.id}'/>" class="btn btn-success btn-sm">Update</a>
                            <a href="delete?id=<c:out value='${pts.id}'/>" class="btn btn-danger btn-sm" onclick="return confirm('Delete this patient record?');">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </main>

    <footer class="fixed-bottom bg-primary py-2">
        <p class="text-center text-light mb-0">&copy; Danindu-Vidushan. All rights reserved.</p>
    </footer>
</body>
</html>
