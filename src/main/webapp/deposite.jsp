<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Deposit Money</title>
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
        .deposit-card {
            background-color: white;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 400px;
        }
        .deposit-card h2 {
            text-align: center;
            color: #28a745;
            margin-bottom: 30px;
        }
        .btn-deposit {
            background-color: #28a745;
            color: white;
            font-weight: bold;
        }
        .btn-deposit:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

<div class="deposit-card">
    <h2>Deposit Money</h2>
    <form action="saveddepo" method="get">
        <input type="hidden" name="id" value="${cd.id}">

        <div class="mb-3">
            <label for="deposite" class="form-label">Current Amount</label>
            <input type="number" class="form-control" id="deposite" name="deposite" value="${cd.deposite}" readonly>
        </div>

        <div class="mb-3">
            <label for="newdepo" class="form-label">Enter Deposit Amount</label>
            <input type="number" class="form-control" id="newdepo" name="newdepo" value="${w}" required>
        </div>

        <div class="d-grid">
            <button type="submit" class="btn btn-deposit">Deposit</button>
        </div>
    </form>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
