<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.asiphe.model.SchoolClass"%>

<%


List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Classes</title>
</head>
<body>

	<h2>Class Management</h2>

	<a href="dashboard.jsp">Back to Dashboard</a>

	<hr>

	<h3>Add Class</h3>

	<form action="${pageContext.request.contextPath}/classes" method="post">


		<input type="hidden" name="action" value="save"> Class Name: <input
			type="text" name="className" required> <br>
		<br> <input type="submit" value="Save Class">

	</form>
	<hr>

	<h3>Class List</h3>

	<table border="1">

		<tr>
			<th>ID</th>
			<th>Class Name</th>
			<th>Students</th>
			<th>Actions</th>
		</tr>

		<%
		if (classes != null) {
			for (SchoolClass schoolClass : classes) {
		%>

		<tr>

			<td><%=schoolClass.getClassId()%></td>

			<td><%=schoolClass.getClassName()%></td>

			<td><%=schoolClass.getStudents() == null ? 0 : schoolClass.getStudents().size()%></td>
			
			<td>

			<a
				href="${pageContext.request.contextPath}/classes?action=edit&id=<%= schoolClass.getClassId() %>">Edit</a>

			|

			<a
				href="${pageContext.request.contextPath}/classes?action=delete&id=<%= schoolClass.getClassId() %>">Delete</a>

	        </td>
	   </tr>

	   <%
				}
			}
		%>

	</table>
	<hr>

	<a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>