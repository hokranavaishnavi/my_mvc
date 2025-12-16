<%@ page contentType="text/html;charset=UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>

   <style>
   *{
       margin:0;
       padding:0;
       box-sizing:border-box;
       font-family:'Poppins', 'Segoe UI', sans-serif;
   }

   /* 🌈 Animated Gradient Background */
   body{
       min-height:100vh;
       background: linear-gradient(120deg,#0f2027,#203a43,#2c5364);
       background-size:400% 400%;
       animation: bgMove 10s ease infinite;
   }

   @keyframes bgMove{
       0%{background-position:0% 50%}
       50%{background-position:100% 50%}
       100%{background-position:0% 50%}
   }

   /* 🔝 Header */
   .header{
       height:65px;
       padding:0 30px;
       display:flex;
       align-items:center;
       justify-content:space-between;
       color:#fff;
       background:rgba(0,0,0,0.4);
       backdrop-filter: blur(12px);
       border-bottom:1px solid rgba(255,255,255,0.15);
   }

   .header h3{
       font-size:20px;
       letter-spacing:1px;
   }

   .header .actions button,
   .header .actions a{
       padding:9px 18px;
       border-radius:25px;
       border:none;
       font-size:13px;
       font-weight:600;
       text-decoration:none;
       color:#fff;
       cursor:pointer;
       background:linear-gradient(135deg,#00f2fe,#4facfe);
       transition:0.3s;
   }

   .header .actions a.logout{
       background:linear-gradient(135deg,#ff512f,#dd2476);
   }

   .header .actions a:hover,
   .header .actions button:hover{
       transform:scale(1.05);
       box-shadow:0 8px 25px rgba(0,0,0,0.4);
   }

   /* 📄 Page Center */
   .page{
       min-height:calc(100vh - 65px);
       display:flex;
       align-items:center;
       justify-content:center;
   }

   /* 🧊 Glass Form Card */
   .form-card{
       width:460px;
       padding:40px;
       border-radius:22px;
       background:rgba(255,255,255,0.15);
       backdrop-filter:blur(18px);
       box-shadow:0 25px 60px rgba(0,0,0,0.6);
       color:#fff;
       animation: floatCard 4s ease-in-out infinite;
   }

   @keyframes floatCard{
       0%,100%{transform:translateY(0)}
       50%{transform:translateY(-10px)}
   }

   h2{
       text-align:center;
       margin-bottom:30px;
       letter-spacing:1px;
   }

   /* 📝 Inputs */
   label{
       margin-top:14px;
       display:block;
       font-size:14px;
       font-weight:600;
   }

   input[type="text"]{
       width:100%;
       padding:12px 14px;
       margin-top:6px;
       border-radius:10px;
       border:none;
       outline:none;
       background:rgba(255,255,255,0.2);
       color:#fff;
       font-size:14px;
   }

   input::placeholder{
       color:#ddd;
   }

   input[type="text"]:focus{
       box-shadow:0 0 12px #00f2fe;
   }

   /* ☑️ Courses */
   .checkbox-group{
       margin-top:12px;
       display:flex;
       gap:14px;
       flex-wrap:wrap;
   }

   .checkbox-group label{
       padding:8px 14px;
       border-radius:20px;
       background:rgba(255,255,255,0.2);
       cursor:pointer;
       transition:0.3s;
   }

   .checkbox-group input{
       display:none;
   }

   .checkbox-group input:checked + span{
       color:#fff;
       font-weight:600;
   }

   .checkbox-group label:hover{
       background:linear-gradient(135deg,#00f2fe,#4facfe);
       box-shadow:0 0 15px rgba(0,242,254,0.6);
   }

   /* 🚀 Submit Button */
   .submit-btn{
       width:100%;
       margin-top:30px;
       padding:14px;
       border:none;
       border-radius:30px;
       font-size:15px;
       font-weight:700;
       color:#fff;
       cursor:pointer;
       background:linear-gradient(135deg,#00f2fe,#4facfe);
       transition:0.3s;
   }

   .submit-btn:hover{
       transform:translateY(-3px);
       box-shadow:0 15px 35px rgba(0,242,254,0.6);
   }
   </style>

</head>

<body>

<!-- 🔝 HEADER -->
<div class="header">
    <h3>Student Management</h3>
    <div class="actions">
        <button onclick="history.back()">Back</button>
        <a href="${pageContext.request.contextPath}/" class="logout">Logout</a>
    </div>
</div>

<!-- 📄 PAGE CONTENT -->
<div class="page">
    <div class="form-card">

        <h2>Update Student</h2>

        <form action="${pageContext.request.contextPath}/student/update" method="post">

            <input type="hidden" name="id" value="${student.id}"/>

            <label>Name</label>
            <input type="text" name="name" value="${student.name}" required>

            <label>Aadhaar</label>
            <input type="text" name="aadhaarNo" value="${student.aadhaar.number}" required>

            <label>Project</label>
            <input type="text" name="projectName" value="${student.project.name}" required>

            <label>Courses</label>

            <c:set var="allCourses" value="" />
            <c:forEach var="c" items="${student.courses}">
                <c:set var="allCourses" value="${allCourses}${c.name}," />
            </c:forEach>

            <div class="checkbox-group">
                <label>
                    <input type="checkbox" name="courses" value="Java"
                    <c:if test="${fn:contains(allCourses,'Java')}">checked</c:if>>
                    Java
                </label>

                <label>
                    <input type="checkbox" name="courses" value="Spring"
                    <c:if test="${fn:contains(allCourses,'Spring')}">checked</c:if>>
                    Spring
                </label>

                <label>
                    <input type="checkbox" name="courses" value="Hibernate"
                    <c:if test="${fn:contains(allCourses,'Hibernate')}">checked</c:if>>
                    Hibernate
                </label>
            </div>

            <button type="submit" class="submit-btn">Update Student</button>

        </form>

    </div>
</div>

</body>
</html>
