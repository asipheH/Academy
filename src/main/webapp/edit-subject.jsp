<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Edit Subject</title>
</head>
<body>

<h2>Edit Subject</h2>

<form action="${pageContext.request.contextPath}/subjects" method="post">

    <input type="hidden"
           name="subjectId"
           value="${subject.subjectId}">

    Subject Name:
    <input type="text"
           name="subjectName"
           value="${subject.subjectName}"
           required>
    <br><br>

    Description:
    <input type="text"
           name="description"
           value="${subject.description}"
           required>
    <br><br>

    <input type="submit" value="Update Subject">

</form>

</body>
</html>