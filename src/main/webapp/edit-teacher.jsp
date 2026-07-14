<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Teacher</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:#f4f6f9;
}

.header{
    background:#2e86de;
    color:white;
    text-align:center;
    padding:20px;
    box-shadow:0 2px 8px rgba(0,0,0,.2);
}

.container{
    width:90%;
    max-width:600px;
    margin:40px auto;
}

.card{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,.1);
}

h2{
    color:#2e86de;
    text-align:center;
    margin-bottom:25px;
}

label{
    display:block;
    margin-bottom:8px;
    font-weight:bold;
    color:#333;
}

input[type=text],
input[type=email]{
    width:100%;
    padding:12px;
    margin-bottom:20px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

input[type=submit]{
    width:100%;
    padding:14px;
    background:#2e86de;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
}

input[type=submit]:hover{
    background:#21618c;
}

.back-btn{
    display:block;
    width:100%;
    margin-top:20px;
    padding:14px;
    text-align:center;
    text-decoration:none;
    background:#34495e;
    color:white;
    border-radius:5px;
    font-weight:bold;
    transition:.3s;
}

.back-btn:hover{
    background:#2c3e50;
}
</style>

</head>
<body>

<div class="header">
    <h1>Learner's Academy</h1>
</div>

<div class="container">

    <div class="card">

        <h2>Edit Teacher</h2>

        <form action="${pageContext.request.contextPath}/teachers" method="post">

            <input type="hidden"
                   name="teacherId"
                   value="${teacher.teacherId}">

            <label>Teacher Name</label>

            <input type="text"
                   name="teacherName"
                   value="${teacher.teacherName}"
                   required>

            <label>Email</label>

            <input type="email"
                   name="email"
                   value="${teacher.email}"
                   required>

            <input type="submit" value="Update Teacher">

        </form>

        <a class="back-btn" href="${pageContext.request.contextPath}/teachers">
            ← Back to Teacher Management
        </a>

    </div>

</div>

</body>
</html>