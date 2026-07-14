<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.asiphe.model.Teacher" %>

<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    Teacher teacher = (Teacher) request.getAttribute("teacher");
    List<Teacher> teachers = (List<Teacher>) request.getAttribute("teachers");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Teachers</title>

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
input[type=email]{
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
    display:block;
    width:100%;
    text-align:center;
    text-decoration:none;
    background:#34495e;
    color:white;
    padding:15px;
    border-radius:8px;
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
    <h1>Learner's Academy - Teacher Management</h1>
</div>

<div class="container">

    <div class="card">

        <h3>
            <%= teacher != null ? "Edit Teacher" : "Add Teacher" %>
        </h3>

        <form action="${pageContext.request.contextPath}/teachers" method="post">

            <input type="hidden"
                   name="action"
                   value="<%= teacher != null ? "update" : "save" %>">

            <input type="hidden"
                   name="id"
                   value="<%= teacher != null ? teacher.getTeacherId() : "" %>">

            <table class="form-table">

                <tr>
                    <td>Full Name</td>
                    <td>
                        <input type="text"
                               name="teacherName"
                               value="<%= teacher != null ? teacher.getTeacherName() : "" %>"
                               required>
                    </td>
                </tr>

                <tr>
                    <td>Email</td>
                    <td>
                        <input type="email"
                               name="email"
                               value="<%= teacher != null ? teacher.getEmail() : "" %>"
                               required>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <input type="submit"
                               value="<%= teacher != null ? "Update Teacher" : "Save Teacher" %>">
                    </td>
                </tr>

            </table>

        </form>

    </div>

    <div class="card">

        <h3>Teacher List</h3>

        <table class="list-table">

            <tr>
                <th>ID</th>
                <th>Teacher Name</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>

            <%
            if(teachers != null){
                for(Teacher teacherItem : teachers){
            %>

            <tr>

                <td><%= teacherItem.getTeacherId() %></td>

                <td><%= teacherItem.getTeacherName() %></td>

                <td><%= teacherItem.getEmail() %></td>

                <td>

                    <a class="action-btn edit"
                       href="${pageContext.request.contextPath}/teachers?action=edit&id=<%= teacherItem.getTeacherId() %>">
                        Edit
                    </a>

                    <a class="action-btn delete"
                       href="${pageContext.request.contextPath}/teachers?action=delete&id=<%= teacherItem.getTeacherId() %>"
                       onclick="return confirm('Are you sure you want to delete this teacher?');">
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

    <a class="back-btn" href="dashboard.jsp">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>