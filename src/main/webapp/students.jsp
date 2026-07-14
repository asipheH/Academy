<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.asiphe.model.Student"%>
<%@ page import="com.asiphe.model.SchoolClass"%>

<%
if (session.getAttribute("admin") == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<Student> students = (List<Student>) request.getAttribute("students");
List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Students</title>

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
    max-width:1100px;
    margin:30px auto;
}

.card{
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 12px rgba(0,0,0,.1);
    margin-bottom:30px;
}

h2,h3{
    color:#2e86de;
    margin-bottom:20px;
}

table{
    width:100%;
    border-collapse:collapse;
}

.form-table td{
    padding:10px;
}

.list-table th,
.list-table td{
    border:1px solid #ddd;
    padding:12px;
    text-align:left;
}

.list-table th{
    background:#2e86de;
    color:white;
}

.list-table tr:nth-child(even){
    background:#f8f9fa;
}

input[type=text],
input[type=email],
select{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
}

input[type=submit]{
    background:#2e86de;
    color:white;
    border:none;
    padding:12px 20px;
    border-radius:5px;
    cursor:pointer;
    font-size:15px;
}

input[type=submit]:hover{
    background:#21618c;
}

.action-btn{
    text-decoration:none;
    color:white;
    padding:6px 12px;
    border-radius:5px;
    margin-right:5px;
}

.edit{
    background:#27ae60;
}

.delete{
    background:#e74c3c;
}

.back-btn{
    display:inline-block;
    margin-top:20px;
    background:#34495e;
    color:white;
    text-decoration:none;
    padding:12px 20px;
    border-radius:5px;
}

.back-btn:hover{
    background:#2c3e50;
}
</style>

</head>
<body>

<div class="header">
    <h1>Student Management</h1>
</div>

<div class="container">

    <div class="card">

        <h3>Add Student</h3>

        <form action="${pageContext.request.contextPath}/students" method="post">

            <input type="hidden" name="action"
                value="<%= request.getAttribute("student") != null ? "update" : "save" %>">

            <table class="form-table">

                <tr>
                    <td>Full Name</td>
                    <td><input type="text" name="fullName" required></td>
                </tr>

                <tr>
                    <td>Email</td>
                    <td><input type="email" name="email" required></td>
                </tr>

                <tr>
                    <td>Class</td>
                    <td>
                        <select name="classId">
                            <%
                            if(classes != null){
                                for(SchoolClass schoolClass : classes){
                            %>

                            <option value="<%= schoolClass.getClassId() %>">
                                <%= schoolClass.getClassName() %>
                            </option>

                            <%
                                }
                            }
                            %>
                        </select>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="Save Student">
                    </td>
                </tr>

            </table>

        </form>

    </div>

    <div class="card">

        <h3>Student List</h3>

        <table class="list-table">

            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Class</th>
                <th>Actions</th>
            </tr>

            <%
            if(students != null){
                for(Student student : students){
            %>

            <tr>

                <td><%= student.getStudentId() %></td>

                <td><%= student.getFullName() %></td>

                <td><%= student.getEmail() %></td>

                <td>
                    <%= student.getSchoolClass() != null
                        ? student.getSchoolClass().getClassName()
                        : "No class assigned" %>
                </td>

                <td>

                    <a class="action-btn edit"
                        href="${pageContext.request.contextPath}/students?action=edit&id=<%= student.getStudentId() %>">
                        Edit
                    </a>

                    <a class="action-btn delete"
                        href="${pageContext.request.contextPath}/students?action=delete&id=<%= student.getStudentId() %>"
                        onclick="return confirm('Are you sure you want to delete this student?');">
                        Delete
                    </a>

                </td>

            </tr>

            <%
                }
            }
            %>

        </table>

    </div>

    <a class="back-btn" href="dashboard.jsp">← Back to Dashboard</a>

</div>

</body>
</html>