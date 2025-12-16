<%@ page contentType="text/html;charset=UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>

    <style>
        /* RESET */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Poppins", "Segoe UI", sans-serif;
        }

        /* Animated background */
        body {
            min-height: 100vh;
            background: linear-gradient(270deg, #141e30, #243b55, #00c6ff);
            background-size: 600% 600%;
            animation: gradientFlow 14s ease infinite;
            color: #fff;
        }

        @keyframes gradientFlow {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Header */
        .header {
            height: 65px;
            padding: 0 30px;
            background: rgba(0,0,0,0.4);
            backdrop-filter: blur(12px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
        }

        .header h3 {
            font-size: 20px;
            font-weight: 600;
        }

        .actions button,
        .actions a {
            margin-left: 10px;
            padding: 8px 18px;
            border-radius: 25px;
            border: none;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            color: #fff;
            background: linear-gradient(135deg, #00c6ff, #0072ff);
            transition: 0.3s ease;
        }

        .actions a.logout {
            background: linear-gradient(135deg, #ff416c, #ff4b2b);
        }

        .actions button:hover,
        .actions a:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.4);
        }

        /* Page Center */
        .page {
            min-height: calc(100vh - 65px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px;
        }

        /* Form Card */
        .form-card {
            width: 430px;
            padding: 40px 35px;
            border-radius: 22px;
            background: rgba(255,255,255,0.18);
            backdrop-filter: blur(18px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
            animation: fadeSlide 0.9s ease forwards;
        }

        @keyframes fadeSlide {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-card h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        /* Input group */
        .field {
            position: relative;
            margin-bottom: 22px;
        }

        .field input {
            width: 100%;
            padding: 14px 14px;
            border-radius: 10px;
            border: none;
            outline: none;
            background: rgba(255,255,255,0.95);
            font-size: 14px;
        }

        .field label {
            position: absolute;
            top: -9px;
            left: 14px;
            background: rgba(0,0,0,0.6);
            padding: 2px 8px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
        }

        .field input:focus {
            box-shadow: 0 0 0 3px rgba(0,198,255,0.4);
        }

        /* Courses */
        .courses {
            margin-top: 10px;
        }

        .courses label {
            display: inline-flex;
            align-items: center;
            margin-right: 15px;
            font-size: 14px;
            cursor: pointer;
        }

        .courses input {
            margin-right: 6px;
            accent-color: #00c6ff;
        }

        /* Submit */
        .submit-btn {
            width: 100%;
            margin-top: 30px;
            padding: 14px;
            border-radius: 35px;
            border: none;
            background: linear-gradient(135deg, #00c6ff, #0072ff);
            font-size: 15px;
            font-weight: 700;
            color: #fff;
            cursor: pointer;
            transition: 0.35s;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.5);
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <h3>Student Management</h3>
    <div class="actions">
        <button onclick="history.back()">Back</button>
        <a href="${pageContext.request.contextPath}/" class="logout">Logout</a>
    </div>
</div>

<!-- PAGE -->
<div class="page">
    <div class="form-card">

        <h2>Add Student</h2>

        <form action="save" method="post">

            <div class="field">
                <label>Name</label>
                <input type="text" name="name" required>
            </div>

            <div class="field">
                <label>Aadhaar</label>
                <input type="text" name="aadhaarNo" required>
            </div>

            <div class="field">
                <label>Project</label>
                <input type="text" name="projectName" required>
            </div>

            <div class="courses">
                <label><input type="checkbox" name="courses" value="Java"> Java</label>
                <label><input type="checkbox" name="courses" value="Spring"> Spring</label>
                <label><input type="checkbox" name="courses" value="Hibernate"> Hibernate</label>
            </div>

            <button class="submit-btn">Add Student</button>

        </form>
    </div>
</div>

</body>
</html>
