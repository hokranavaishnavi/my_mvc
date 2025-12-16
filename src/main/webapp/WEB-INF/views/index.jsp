<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Management System</title>

    <style>
        /* RESET */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Poppins", "Segoe UI", sans-serif;
        }

        /* Animated gradient background */
        body {
            height: 100vh;
            background: linear-gradient(270deg, #1d2671, #c33764, #00c6ff);
            background-size: 600% 600%;
            animation: gradientMove 12s ease infinite;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        @keyframes gradientMove {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Glass card */
        .container {
            width: 420px;
            padding: 45px 35px;
            border-radius: 18px;
            background: rgba(255, 255, 255, 0.18);
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
            box-shadow: 0 25px 45px rgba(0,0,0,0.4);
            text-align: center;
            color: #fff;
            animation: fadeUp 1s ease forwards;
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h2 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
            letter-spacing: 0.5px;
        }

        .subtitle {
            font-size: 14px;
            opacity: 0.9;
            margin-bottom: 30px;
        }

        /* Button group */
        .btn-group {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .btn {
            position: relative;
            padding: 14px;
            border-radius: 35px;
            text-decoration: none;
            font-size: 15px;
            font-weight: 600;
            color: #fff;
            transition: all 0.35s ease;
            overflow: hidden;
        }

        /* Glow effect */
        .btn::before {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(120deg, transparent, rgba(255,255,255,0.4), transparent);
            transform: translateX(-100%);
            transition: 0.5s;
        }

        .btn:hover::before {
            transform: translateX(100%);
        }

        .btn:hover {
            transform: translateY(-3px) scale(1.02);
            box-shadow: 0 12px 25px rgba(0,0,0,0.4);
        }

        /* Button colors */
        .primary {
            background: linear-gradient(135deg, #00c6ff, #0072ff);
        }

        .success {
            background: linear-gradient(135deg, #28a745, #5ddf85);
        }

        /* Footer text */
        .footer {
            margin-top: 25px;
            font-size: 12px;
            opacity: 0.85;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Student Management System</h2>
    <p class="subtitle">Manage students efficiently & securely</p>

    <div class="btn-group">
        <a href="student/all" class="btn primary">📋 View Students</a>
        <a href="student/add" class="btn success">➕ Add Student</a>
    </div>

    <div class="footer">
        © 2025 College Portal
    </div>
</div>

</body>
</html>
