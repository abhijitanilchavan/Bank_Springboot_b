<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Records</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<script>
function deleteinf(){
    alert("delete....");
    document.fn.action = "delete";
    document.fn.submit();
}

function see(){
    alert("seee....");
    document.fn.action = "see";
    document.fn.submit();
}

function editpage(){
    alert("edit....");
    document.fn.action = "edit";
    document.fn.submit();
}
</script>

</head>

<body class="bg-light">

<a href="home.jsp" class="btn btn-secondary"
   style="position:absolute; top:20px; left:20px;">
   ← Back
</a>

<div class="container mt-4">

    <h1 class="text-center mb-4">View</h1>

    <!-- Search Bar -->
    <form action="searchbyname" method="get" class="mb-3">
        <div class="input-group">
            <input type="text" class="form-control" name="name" placeholder="Enter Name to search">
            <button type="submit" class="btn btn-success">Search</button>
        </div>
    </form>

    <form name="fn">
        <div class="table-responsive">
            <table class="table table-bordered table-hover table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>Select</th>
                        <th>Id</th>
                        <th>Name</th>
                        <th>Number</th>
                        <th>Address</th>
                        <th>Adhar No</th>
                        <th>Pan No</th>
                        <th>Deposit</th>
                        <th>Username</th>
                        <th>Password</th>
                        <th colspan="3" class="text-center">Action</th>
                    </tr>
                </thead>

                <tbody>
                <c:forEach items="${d}" var="cd">
                    <tr>
                        <td><input class="form-check-input" type="radio" name="id" value="${cd.id}"></td>
                        <td>${cd.id}</td>
                        <td>${cd.name}</td>
                        <td>${cd.number}</td>
                        <td>${cd.adress}</td>
                        <td>${cd.adharno}</td>
                        <td>${cd.panno}</td>
                        <td>${cd.deposite}</td>
                        <td>${cd.username}</td>
                        <td>${cd.password}</td>
                        <td>
                            <button type="button" class="btn btn-danger btn-sm" onclick="deleteinf()">Delete</button>
                        </td>
                        <td>
                            <button type="submit" formaction="see" class="btn btn-primary btn-sm" onclick="see()">See</button>
                        </td>
                        <td>
                            <button type="button" class="btn btn-warning btn-sm" onclick="editpage()">Edit</button>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </form>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
