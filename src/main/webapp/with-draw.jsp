<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Withdraw Money</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f1f5f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .withdraw-card {
            background-color: white;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 400px;
        }
        .withdraw-card h2 {
            text-align: center;
            color: #2575fc;
            margin-bottom: 30px;
        }
        .btn-withdraw {
            background-color: #2575fc;
            color: white;
            font-weight: bold;
        }
        .btn-withdraw:hover {
            background-color: #1a5ed8;
        }
    </style>
</head>
<body>

<div class="withdraw-card">
    <h2>Withdraw Money</h2>
    <form action="saved" method="get">
        <input type="hidden" name="id" value="${cd.id}">

        <div class="mb-3">
            <label for="deposite" class="form-label">Current Amount</label>
            <input type="number" class="form-control" id="deposite" name="deposite" value="${cd.deposite}" readonly>
        </div>

        <div class="mb-3">
            <label for="withdrawls" class="form-label">Enter Withdraw Amount</label>
            <input type="number" class="form-control" id="withdrawls" name="withdrawls" value="${w}" required>
        </div>

        <div class="d-grid">
            <button type="submit" class="btn btn-withdraw">Withdraw</button>
        </div>
    </form>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
