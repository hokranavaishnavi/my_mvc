<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page isELIgnored="false" %>

<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);
%>


<!DOCTYPE html>
<html>
<head>
    <title>Student List</title>

    <style>
    *{
        margin:0;
        padding:0;
        box-sizing:border-box;
        font-family:'Poppins','Segoe UI',sans-serif;
    }

    /* 🌌 Gradient Background */
    body{
        min-height:100vh;
        background: linear-gradient(135deg,#141e30,#243b55);
        background-attachment: fixed;
    }

    /* 🧊 Glass Container */
    .container{
        width:94%;
        margin:40px auto;
        padding:30px;
        border-radius:22px;
        background:rgba(255,255,255,0.15);
        backdrop-filter: blur(18px);
        box-shadow:0 30px 70px rgba(0,0,0,0.6);
        color:#fff;
    }

    /* 🔝 Top Bar */
    .top-buttons{
        display:flex;
        justify-content:space-between;
        align-items:center;
        margin-bottom:25px;
    }

    .nav-btn{
        padding:10px 22px;
        border-radius:30px;
        border:none;
        font-size:14px;
        font-weight:600;
        cursor:pointer;
        text-decoration:none;
        color:#fff;
        transition:0.3s;
    }

    .back{
        background:linear-gradient(135deg,#00f2fe,#4facfe);
    }

    .logout{
        background:linear-gradient(135deg,#ff512f,#dd2476);
    }

    .nav-btn:hover{
        transform:scale(1.08);
        box-shadow:0 10px 30px rgba(0,0,0,0.4);
    }

    /* 📋 Title */
    h2{
        text-align:center;
        margin-bottom:25px;
        font-size:26px;
        letter-spacing:1px;
    }

    /* 📊 Table */
    table{
        width:100%;
        border-collapse:separate;
        border-spacing:0 12px;
    }

    /* Header */
    th{
        padding:14px;
        text-transform:uppercase;
        font-size:13px;
        letter-spacing:1px;
        background:linear-gradient(135deg,#1d4350,#a43931);
        color:#fff;
    }

    th:first-child{border-radius:12px 0 0 12px;}
    th:last-child{border-radius:0 12px 12px 0;}

    /* Rows */
    td{
        padding:14px;
        text-align:center;
        background:rgba(255,255,255,0.12);
        color:#fff;
    }

    tr td:first-child{border-radius:12px 0 0 12px;}
    tr td:last-child{border-radius:0 12px 12px 0;}

    tr:hover td{
        background:rgba(255,255,255,0.25);
        box-shadow:0 8px 25px rgba(0,0,0,0.4);
    }

    /* ✏️ Action Buttons */
    .action-group{
        display:flex;
        justify-content:center;
        gap:12px;
    }

    .action-btn{
        padding:7px 18px;
        border-radius:25px;
        font-size:13px;
        font-weight:600;
        text-decoration:none;
        color:#fff;
        transition:0.3s;
    }

    .edit{
        background:linear-gradient(135deg,#43cea2,#185a9d);
    }

    .delete{
        background:linear-gradient(135deg,#ff416c,#ff4b2b);
    }

    .action-btn:hover{
        transform:translateY(-3px) scale(1.05);
        box-shadow:0 12px 30px rgba(0,0,0,0.6);
    }

    /* 📱 Responsive */
    @media(max-width:900px){
        table,thead,tbody,tr,td,th{
            display:block;
        }

        th{display:none;}

        tr{
            margin-bottom:18px;
        }

        td{
            text-align:right;
            position:relative;
            padding-left:50%;
        }

        td::before{
            content:attr(data-label);
            position:absolute;
            left:15px;
            font-weight:600;
            text-align:left;
        }
    }
    </style>

</head>

<body>

<div class="container">

    <!-- 🔝 Back & Logout -->
    <div class="top-buttons">

    <button type="button" class="nav-btn back" onclick="history.back()">
        Back
    </button>

        <a href="${pageContext.request.contextPath}/" class="nav-btn logout">Logout</a>
    </div>

    <h2>Student List</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Aadhaar</th>
            <th>Project</th>
            <th>Courses</th>
            <th>Action</th>
        </tr>

        <c:forEach var="s" items="${students}">
            <tr>
                <td>${s.id}</td>
                <td>${s.name}</td>
                <td>${s.aadhaar.number}</td>
                <td>${s.project.name}</td>
                <td>
                    <c:forEach var="c" items="${s.courses}">
                        ${c.name},
                    </c:forEach>
                </td>
                <td>
                    <div class="action-group">
                        <a href="edit/${s.id}" class="action-btn edit">Edit</a>

                        <a href="${pageContext.request.contextPath}/student/delete/${s.id}"
                           class="action-btn delete"
                           onclick="return confirm('Are you sure you want to delete this student?')">
                           Delete
                        </a>
                    </div>
                </td>
            </tr>
        </c:forEach>

    </table>
</div>

</body>
</html>
