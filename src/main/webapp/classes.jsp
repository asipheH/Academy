<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.asiphe.model.SchoolClass"%>

<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Classes</title>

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

input[type=text]{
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
    <h1>Learner's Academy - Class Management</h1>
</div>

<div class="container">

    <div class="card">

        <h3>Add Class</h3>

        <form action="${pageContext.request.contextPath}/classes" method="post">

            <input type="hidden" name="action" value="save">

            <table class="form-table">

                <tr>
                    <td>Class Name</td>

                    <td>
                        <input type="text"
                               name="className"
                               required>
                    </td>
                </tr>

                <tr>
                    <td></td>

                    <td>
                        <input type="submit" value="Save Class">
                    </td>
                </tr>

            </table>

        </form>

    </div>

    <div class="card">

        <h3>Class List</h3>

        <table class="list-table">

            <tr>
                <th>ID</th>
                <th>Class Name</th>
                <th>Students</th>
                <th>Actions</th>
            </tr>

            <%
            if(classes != null){
                for(SchoolClass schoolClass : classes){
            %>

            <tr>

                <td><%= schoolClass.getClassId() %></td>

                <td><%= schoolClass.getClassName() %></td>

                <td>
                    <%= schoolClass.getStudents() == null
                        ? 0
                        : schoolClass.getStudents().size() %>
                </td>

                <td>

                    <a class="action-btn edit"
                       href="${pageContext.request.contextPath}/classes?action=edit&id=<%= schoolClass.getClassId() %>">
                        Edit
                    </a>

                    <a class="action-btn delete"
                       href="${pageContext.request.contextPath}/classes?action=delete&id=<%= schoolClass.getClassId() %>"
                       onclick="return confirm('Are you sure you want to delete this class?');">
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