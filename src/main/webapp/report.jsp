<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.asiphe.model.*" %>

<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");
    SchoolClass selectedClass = (SchoolClass) request.getAttribute("selectedClass");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Class Report</title>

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
    color:#fff;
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
    background:#fff;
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

.report-table th,
.report-table td{
    border:1px solid #ddd;
    padding:12px;
    text-align:left;
}

.report-table th{
    background:#2e86de;
    color:#fff;
}

.report-table tr:nth-child(even){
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
    <h1>Learner's Academy</h1>
    <h2>Class Report</h2>
</div>

<div class="container">

    <div class="card">

        <h3>Generate Report</h3>

        <form action="${pageContext.request.contextPath}/reports" method="get">

            <table class="form-table">

                <tr>
                    <td>Select Class</td>

                    <td>
                        <select name="classId">

                            <option value="">Choose Class</option>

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
                        <input type="submit" value="Generate Report">
                    </td>
                </tr>

            </table>

        </form>

    </div>

    <%
    if(selectedClass != null){
    %>

    <div class="card">

        <h3>Class: <%= selectedClass.getClassName() %></h3>

        <h3>Students</h3>

        <table class="report-table">

            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
            </tr>

            <%
            if(selectedClass.getStudents() != null){
                for(Student student : selectedClass.getStudents()){
            %>

            <tr>
                <td><%= student.getStudentId() %></td>
                <td><%= student.getFullName() %></td>
                <td><%= student.getEmail() %></td>
            </tr>

            <%
                }
            }
            %>

        </table>

    </div>

    <div class="card">

        <h3>Subjects</h3>

        <table class="report-table">

            <tr>
                <th>ID</th>
                <th>Subject</th>
            </tr>

            <%
            if(selectedClass.getClassSubject() != null){
                for(ClassSubject cs : selectedClass.getClassSubject()){
            %>

            <tr>
                <td><%= cs.getSubject().getSubjectId() %></td>
                <td><%= cs.getSubject().getSubjectName() %></td>
            </tr>

            <%
                }
            }
            %>

        </table>

    </div>

    <div class="card">

        <h3>Teachers</h3>

        <table class="report-table">

            <tr>
                <th>Teacher</th>
                <th>Subject</th>
            </tr>

            <%
            if(selectedClass.getTeacherAssignment() != null){
                for(TeacherAssignment assignment : selectedClass.getTeacherAssignment()){
            %>

            <tr>
                <td><%= assignment.getTeacher().getTeacherName() %></td>
                <td><%= assignment.getSubject().getSubjectName() %></td>
            </tr>

            <%
                }
            }
            %>

        </table>

    </div>

    <%
    }
    %>

    <a class="back-btn" href="dashboard.jsp">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>