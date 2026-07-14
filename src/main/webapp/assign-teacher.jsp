<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.asiphe.model.*"%>

<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    List<TeacherAssignment> assignments =
            (List<TeacherAssignment>) request.getAttribute("assignments");

    List<Teacher> teachers =
            (List<Teacher>) request.getAttribute("teachers");

    List<SchoolClass> classes =
            (List<SchoolClass>) request.getAttribute("classes");

    List<Subject> subjects =
            (List<Subject>) request.getAttribute("subjects");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Assign Teachers</title>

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
    background:#e74c3c;
    padding:6px 12px;
    border-radius:5px;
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
    <h1>Assign Teachers to Classes</h1>
</div>

<div class="container">

    <div class="card">

        <h3>Assign Teacher</h3>

        <form action="${pageContext.request.contextPath}/teacher-assignments" method="post">

            <table class="form-table">

                <tr>
                    <td>Teacher</td>
                    <td>
                        <select name="teacherId">
                            <%
                            for(Teacher teacher : teachers){
                            %>
                            <option value="<%= teacher.getTeacherId() %>">
                                <%= teacher.getTeacherName() %>
                            </option>
                            <%
                            }
                            %>
                        </select>
                    </td>
                </tr>

                <tr>
                    <td>Subject</td>
                    <td>
                        <select name="subjectId">
                            <%
                            for(Subject subject : subjects){
                            %>
                            <option value="<%= subject.getSubjectId() %>">
                                <%= subject.getSubjectName() %>
                            </option>
                            <%
                            }
                            %>
                        </select>
                    </td>
                </tr>

                <tr>
                    <td>Class</td>
                    <td>
                        <select name="classId">
                            <%
                            for(SchoolClass schoolClass : classes){
                            %>
                            <option value="<%= schoolClass.getClassId() %>">
                                <%= schoolClass.getClassName() %>
                            </option>
                            <%
                            }
                            %>
                        </select>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="Assign Teacher">
                    </td>
                </tr>

            </table>

        </form>

    </div>

    <div class="card">

        <h3>Current Assignments</h3>

        <table class="list-table">

            <tr>
                <th>ID</th>
                <th>Teacher</th>
                <th>Subject</th>
                <th>Class</th>
                <th>Actions</th>
            </tr>

            <%
            if(assignments != null){
                for(TeacherAssignment assignment : assignments){
            %>

            <tr>

                <td><%= assignment.getId() %></td>

                <td><%= assignment.getTeacher().getTeacherName() %></td>

                <td><%= assignment.getSubject().getSubjectName() %></td>

                <td><%= assignment.getSchoolClass().getClassName() %></td>

                <td>
                    <a class="action-btn"
                       href="${pageContext.request.contextPath}/teacher-assignments?action=delete&id=<%= assignment.getId() %>"
                       onclick="return confirm('Remove this teacher assignment?');">
                        Remove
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