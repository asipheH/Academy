<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.asiphe.model.Subject" %>

<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    Subject subject = (Subject) request.getAttribute("subject");
    List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Subjects</title>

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
    <h1>Learner's Academy - Subject Management</h1>
</div>

<div class="container">

    <div class="card">

        <h3>
            <%= subject != null ? "Edit Subject" : "Add Subject" %>
        </h3>

        <form action="${pageContext.request.contextPath}/subjects" method="post">

            <input type="hidden"
                   name="action"
                   value="<%= subject != null ? "update" : "save" %>">

            <input type="hidden"
                   name="id"
                   value="<%= subject != null ? subject.getSubjectId() : "" %>">

            <table class="form-table">

                <tr>
                    <td>Subject Name</td>
                    <td>
                        <input type="text"
                               name="subjectName"
                               value="<%= subject != null ? subject.getSubjectName() : "" %>"
                               required>
                    </td>
                </tr>

                <tr>
                    <td>Description</td>
                    <td>
                        <input type="text"
                               name="description"
                               value="<%= subject != null ? subject.getDescription() : "" %>"
                               required>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <input type="submit"
                               value="<%= subject != null ? "Update Subject" : "Save Subject" %>">
                    </td>
                </tr>

            </table>

        </form>

    </div>

    <div class="card">

        <h3>Subject List</h3>

        <table class="list-table">

            <tr>
                <th>ID</th>
                <th>Subject Name</th>
                <th>Description</th>
                <th>Actions</th>
            </tr>

            <%
            if(subjects != null){
                for(Subject subjectItem : subjects){
            %>

            <tr>

                <td><%= subjectItem.getSubjectId() %></td>

                <td><%= subjectItem.getSubjectName() %></td>

                <td><%= subjectItem.getDescription() %></td>

                <td>

                    <a class="action-btn edit"
                       href="${pageContext.request.contextPath}/subjects?action=edit&id=<%= subjectItem.getSubjectId() %>">
                        Edit
                    </a>

                    <a class="action-btn delete"
                       href="${pageContext.request.contextPath}/subjects?action=delete&id=<%= subjectItem.getSubjectId() %>"
                       onclick="return confirm('Are you sure you want to delete this subject?');">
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