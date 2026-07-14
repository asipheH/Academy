<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.asiphe.model.Student" %>
<%@ page import="com.asiphe.model.SchoolClass" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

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
    margin-bottom:25px;
    text-align:center;
}

label{
    display:block;
    margin-bottom:8px;
    font-weight:bold;
    color:#333;
}

input[type=text],
input[type=email],
select{
    width:100%;
    padding:12px;
    margin-bottom:20px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

button{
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

button:hover{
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

<%
    Student student = (Student) request.getAttribute("student");
    List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");
%>

<div class="header">
    <h1>Learner's Academy - Edit Student</h1>
</div>

<div class="container">

    <div class="card">


        <form action="${pageContext.request.contextPath}/students" method="post">

            <input type="hidden" name="action" value="update">

            <input type="hidden"
                   name="studentId"
                   value="<%= student.getStudentId() %>">

            <label>Full Name</label>

            <input type="text"
                   name="fullName"
                   value="<%= student.getFullName() %>"
                   required>

            <label>Email</label>

            <input type="email"
                   name="email"
                   value="<%= student.getEmail() %>"
                   required>

            <label>Class</label>

            <select name="classId" required>

                <%
                for (SchoolClass cls : classes) {
                %>

                <option value="<%= cls.getClassId() %>"
                    <%= cls.getClassId().equals(student.getSchoolClass().getClassId())
                        ? "selected"
                        : "" %>>
                    <%= cls.getClassName() %>
                </option>

                <%
                }
                %>

            </select>

            <button type="submit">Update Student</button>

        </form>

        <a class="back-btn" href="${pageContext.request.contextPath}/students">
            ← Back to Student Management
        </a>

    </div>

</div>

</body>
</html>