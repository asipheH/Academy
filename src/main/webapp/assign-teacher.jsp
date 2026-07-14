<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.asiphe.model.*"%>

<%
List<TeacherAssignment> assignments = (List<TeacherAssignment>) request.getAttribute("assignments");

List<Teacher> teachers = (List<Teacher>) request.getAttribute("teachers");

List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");

List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Assign Teachers</title>
</head>
<body>

	<h2>Assign Teachers To Classes</h2>

	<a href="dashboard.jsp">Back to Dashboard</a>

	<hr>

	<form action="${pageContext.request.contextPath}/teacher-assignments"
		method="post">

		Teacher: <select name="teacherId">

			<%
			for (Teacher teacher : teachers) {
			%>

			<option value="<%= teacher.getTeacherId()%>">
				<%= teacher.getTeacherName()%>
			</option>

			<%
			}
			%>

		</select> 
		<br>
		<br> Subject: <select name="subjectId">

			<%
			for (Subject subject : subjects) {
			%>

			<option value="<%=subject.getSubjectId()%>">
				<%=subject.getSubjectName()%>
			</option>

			<%
			}
			%>

		</select>
		<br><br>
		
		Classes:
		<select name="classId">

			<%
			for (SchoolClass schoolClass : classes) {
			%>

			<option value="<%=schoolClass.getClassId()%>">
				<%=schoolClass.getClassName()%>
			</option>

			<%
			}
			%>

		</select>
		<br><br>
		
		
		
		
		<input type="submit" value="Assign Teacher">

	</form>
	<hr>

	<h3>Current Assignments</h3>

	<table border="1">

		<tr>
			<th>ID</th>
			<th>Teacher</th>
			<th>Subject</th>
			<th>Class</th>
			<th>Actions</th>
		</tr>

		<%
		if (assignments != null) {
			for (TeacherAssignment assignment : assignments) {
		%>

		<tr>

			<td><%=assignment.getId()%></td>

			<td>
				<%=assignment.getTeacher().getTeacherName()%>
			</td>
			
			<td>
				<%=assignment.getSubject().getSubjectName()%>
			</td>
			
			<td>
				<%=assignment.getSchoolClass().getClassName()%>
			</td>

			

			<td><a
				href="${pageContext.request.contextPath}/teacher-assignments?action=delete&id=<%= assignment.getId() %>">
					Remove </a></td>
		</tr>

		<%
		}
		}
		%>
	</table>


	<a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>