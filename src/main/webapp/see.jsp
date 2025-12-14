<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Details</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* ----------- Page Background ----------- */
body {
    background: linear-gradient(135deg, #e3f2fd, #bbdefb);
    font-family: 'Segoe UI', sans-serif;
}

/* ----------- Card Styling ----------- */
.card {
    border-radius: 18px;
    overflow: hidden;
    animation: fadeIn 1.2s ease;
    border: none;
}

.card-header {
    background: linear-gradient(135deg, #1976d2, #0d47a1);
    padding: 20px;
    border-bottom: none;
}

.card-header h3 {
    font-weight: 600;
    letter-spacing: 1px;
}

/* ----------- Card Body ----------- */
.card-body {
    background: #ffffff;
    padding: 35px;
    border-radius: 0 0 18px 18px;
    box-shadow: inset 0 0 10px rgba(0,0,0,0.05);
}

/* ----------- Row Styling ----------- */
.row {
    padding: 12px 0;
    border-bottom: 1px solid #e0e0e0;
}

.row:last-child {
    border-bottom: none;
}

/* ----------- Labels & Values ----------- */
h5 {
    font-size: 1.1rem;
    margin: 0;
}

h5 strong {
    color: #0d47a1;
    text-transform: uppercase;
    font-size: 0.95rem;
}

/* ----------- Simple Fade Animation ----------- */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

</style>

</head>
<body>

<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header text-white">
            <h3 class="mb-0">Customer Details</h3>
        </div>

        <div class="card-body">

            <div class="row mb-3">
                <div class="col-md-6">
                    <h5><strong>ID:</strong> ${cd.id}</h5>
                </div>
                <div class="col-md-6">
                    <h5><strong>Name:</strong> ${cd.name}</h5>
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-6">
                    <h5><strong>Number:</strong> ${cd.number}</h5>
                </div>
                <div class="col-md-6">
                    <h5><strong>Address:</strong> ${cd.adress}</h5>
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-6">
                    <h5><strong>Adhar No:</strong> ${cd.adharno}</h5>
                </div>
                <div class="col-md-6">
                    <h5><strong>Pan No:</strong> ${cd.panno}</h5>
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-6">
                    <h5><strong>Deposit:</strong> ${cd.deposite}</h5>
                </div>
                <div class="col-md-6">
                    <h5><strong>Username:</strong> ${cd.username}</h5>
                </div>
            </div>

            <div class="row">
                <div class="col-md-6">
                    <h5><strong>Password:</strong> ${cd.password}</h5>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
