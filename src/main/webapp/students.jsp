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
</head>
<body>

	<h2>Student Management</h2>

	<a href="dashboard.jsp">Back to Dashboard</a>

	<hr>

	<h3>Add Student</h3>

	<form action="${pageContext.request.contextPath}/students"
		method="post">


		<input type="hidden" name="action"
			value=<%=request.getAttribute("student") != null ? "update" : "save"%>>

		<table>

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
				<td><select name="classId">
						<%
						if (classes != null) {
							for (SchoolClass schoolClass : classes) {
						%>
						<option value="<%=schoolClass.getClassId()%>">

							<%=schoolClass.getClassName()%>

						</option>

						<%
						}
						}
						%>
				</select></td>
			</tr>

			<tr>

				<td></td>

				<td><input type="submit" value="Save Student" /></td>

			</tr>

		</table>
	</form>
	<hr>

	<h3>Student List</h3>
	<table border="1">
		<tr>

			<th>ID</th>
			<th>Full Name</th>
			<th>Email</th>
			<th>Class</th>
			<th>Actions</th>
		</tr>

		<%
		if (students != null) {
			for (Student student : students) {
		%>

		<tr>
			<td><%=student.getStudentId()%></td>

			<td><%=student.getFullName()%></td>

			<td><%=student.getEmail()%></td>

			<td><%=student.getSchoolClass() != null ? student.getSchoolClass().getClassName() : "No class assigned"%>
			</td>

			<td><a
				href="${pageContext.request.contextPath}/students?action=edit&id=<%= student.getStudentId() %>">
					Edit </a> | <a
				href="${pageContext.request.contextPath}/students?action=delete&id=<%= student.getStudentId() %>"
				onclick="return confirm('Are you sure you want to delete this student?');">
					Delete </a></td>
		</tr>

		<%
		}
		}
		%>
	</table>
	<hr>

	<br>

	<a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>