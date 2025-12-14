<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Message</title>
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f7f9fc;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .message-box {
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: white;
            max-width: 400px;
        }
        .message-box h2 {
            font-size: 1.8rem;
            margin-bottom: 20px;
        }
        .btn-home {
            background: #fff;
            color: #2575fc;
            font-weight: bold;
            border-radius: 50px;
            padding: 10px 30px;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        .btn-home:hover {
            background: #2575fc;
            color: white;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="message-box">
    <h2>${message}</h2>
    <a href="/" class="btn-home">Go Home</a>
</div>

<!-- Bootstrap JS CDN (Optional for components) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
