<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Abhijit Private Limited Bank</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to bottom right, #e8f0ff, #ffffff);
            font-family: 'Segoe UI', sans-serif;
        }

        .header-box {
            background: #004aad;
            color: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            margin-bottom: 40px;
        }

        .option-box {
            padding: 30px;
            border-radius: 12px;
            background: #ffffff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: 0.3s ease;
            text-align: center;
            font-size: 20px;
            font-weight: 600;
            color: #333;
            border: 2px solid transparent;
        }

        .option-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.15);
            background: #f0f7ff;
            border-color: #004aad;
        }

        a {
            text-decoration: none;
            color: inherit;
        }
    </style>
</head>
<body>

    <div class="container py-5">

        <div class="header-box text-center">
            <h1 class="fw-bold">Welcome to Abhijit Private Limited Bank</h1>
            <p class="mt-2">Your Trusted Partner for Secure Banking</p>
        </div>

        <div class="row g-4">

            <div class="col-md-3">
                <a href="addpage">
                    <div class="option-box">Join Our Bank<br><span style="font-size: 15px; font-weight: 400;">(Connect With Us)</span></div>
                </a>
            </div>

            <div class="col-md-3">
                <a href="withdrawloginpage">
                    <div class="option-box">WITHDRAW</div>
                </a>
            </div>

            <div class="col-md-3">
                <a href="depositeloginpage">
                    <div class="option-box">DEPOSIT</div>
                </a>
            </div>

            <div class="col-md-3">
                <a href="viewpage">
                    <div class="option-box">VIEW</div>
                </a>
            </div>

        </div>

    </div>

</body>
</html>
