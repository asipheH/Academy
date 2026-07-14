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
</head>
<body>

<%
    Student student = (Student) request.getAttribute("student");
    List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");
%>

<h2>Edit Student</h2>

<form action="${pageContext.request.contextPath}/students" method="post">

    <input type="hidden" name="action" value="update">

    <input type="hidden"
           name="studentId"
           value="<%= student.getStudentId() %>">

    <p>
        <label>Full Name:</label><br>
        <input type="text"
               name="fullName"
               value="<%= student.getFullName() %>"
               required>
    </p>

    <p>
        <label>Email:</label><br>
        <input type="email"
               name="email"
               value="<%= student.getEmail() %>"
               required>
    </p>

    <p>
        <label>Class:</label><br>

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
    </p>

    <button type="submit">Update Student</button>

</form>

<br>

</body>
</html>