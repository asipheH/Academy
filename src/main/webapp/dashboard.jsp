<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Learner's Academy - Dashboard</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    background:#f4f6f9;
}

.header{
    color:black;
    padding:20px;
    text-align:center;
    box-shadow:0 2px 8px rgba(0,0,0,0.2);
}

.container{
    width:80%;
    max-width:900px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,0.1);
}

.welcome{
    font-size:18px;
    margin-bottom:25px;
}

.welcome strong{
    color:#2e86de;
}

h3{
    margin-bottom:20px;
    color:#333;
}

.menu{
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(250px,1fr));
    gap:15px;
}

.menu a{
    display:block;
    text-decoration:none;
    background:#3498db;
    color:white;
    padding:15px;
    text-align:center;
    border-radius:8px;
    transition:0.3s;
    font-weight:bold;
    font-size:16px;
}

.menu a:hover{
    background:#21618c;
    transform:translateY(-2px);
}

.logout-container{
    margin-top:40px;
}

.logout{
    display:block;
    width:100%;
    text-align:center;
    padding:18px;
    background:#e74c3c;
    color:white;
    text-decoration:none;
    font-size:22px;
    font-weight:bold;
    border-radius:8px;
    transition:0.3s;
}

.logout:hover{
    background:#c0392b;
    transform:translateY(-2px);
}
</style>

</head>
<body>

<div class="header">
    <h1>Learner's Academy - Admin Dashboard</h1>
</div>

<div class="container">

    <p class="welcome">
        Welcome,
        <strong>
            <%= ((com.asiphe.model.admin)session.getAttribute("admin")).getUserName() %>
        </strong>
    </p>

    <h3>Dashboard Menu</h3>

    <div class="menu">

        <a href="${pageContext.request.contextPath}/students">
            1.Manage Students
        </a>

        <a href="${pageContext.request.contextPath}/teachers">
            2.Manage Teachers
        </a>

        <a href="${pageContext.request.contextPath}/subjects">
            3.Manage Subjects
        </a>

        <a href="${pageContext.request.contextPath}/classes">
            4.Manage Classes
        </a>

        <a href="${pageContext.request.contextPath}/class-subjects">
            5.Assign Subjects to Classes
        </a>

        <a href="${pageContext.request.contextPath}/teacher-assignments">
            6.Assign Teachers to Classes
        </a>

        <a href="${pageContext.request.contextPath}/reports">
            7.View Class Report
        </a>

    </div>

    <div class="logout-container">
        <a class="logout" href="${pageContext.request.contextPath}/logout">
            Logout
        </a>
    </div>

</div>

</body>
</html>