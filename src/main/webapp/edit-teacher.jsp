<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Edit Teacher</title>
</head>
<body>

<h2>Edit Teacher</h2>

<form action="${pageContext.request.contextPath}/teachers" method="post">
    <input type="hidden"
           name="teacherId"
           value="${teacher.teacherId}">

    Name:
    <input type="text"
           name="teacherName"
           value="${teacher.teacherName}"
           required>
    <br><br>

    Email:
    <input type="email"
           name="email"
           value="${teacher.email}"
           required>
    <br><br>

    <input type="submit" value="Update Teacher">

</form>

</body>
</html>