<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Add Customer</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Edit details</h4>
        </div>

        <div class="card-body">
            <form action="save" method="POST">

                <!-- Added Customer ID field -->
                <div class="mb-3">
                    <label class="form-label">Customer ID</label>
                    <input type="number" name="id" class="form-control" value="${cd.id}">
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Customer Name</label>
                        <input type="text" name="name" class="form-control" value="${cd.name}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Account Number</label>
                        <input type="number" name="number" class="form-control" value="${cd.number}">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Address</label>
                    <input type="text" name="adress" class="form-control" value="${cd.adress}">
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Aadhar Number</label>
                        <input type="number" name="adharno" class="form-control" value="${cd.adharno}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">PAN Number</label>
                        <input type="text" name="panno" class="form-control" value="${cd.panno}">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Deposit Amount</label>
                    <input type="number" step="0.01" name="deposite" class="form-control" value="${cd.deposite}">
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Username</label>
                        <input type="text" name="username" class="form-control" value="${cd.username}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control" value="${cd.password}">
                    </div>
                </div>

                <button type="submit" class="btn btn-success w-100">Update Customer Details</button>

            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>