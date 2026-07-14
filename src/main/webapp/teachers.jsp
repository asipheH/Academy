<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="java.util.List" %>    
<%@ page import="com.asiphe.model.Teacher" %>

<%

	if(session.getAttribute("admin") == null){
		response.sendRedirect("login.jsp");
		return;
	}

	Teacher teacher = (Teacher)request.getAttribute("teacher"); 

	List<Teacher> teachers = (List<Teacher>) request.getAttribute("teachers");
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Teachers</title>
</head>
<body>

	<h2>Teacher Management </h2>
	<a href="dashboard.jsp">Dashboard</a>
	<hr>
	
	<h3>
		<%= teacher != null ? "Edit Teacher" : "Add Teacher" %>
	</h3>
	
	<form action="${pageContext.request.contextPath}/teachers" method="post">
	
		<input type="hidden"
			   name="action"
			   value="<%= teacher != null ? "update" : "save" %>">
			   
	   <input type="hidden"
			   name="id"
			   value="<%= teacher != null ? teacher.getTeacherId() : "" %>">	   
	
	<table>
	
		<tr>
			<td>Full Name</td>
			
			<td>
				<input type="text"
					   name="teacherName"
					   value="<%= teacher != null ? teacher.getTeacherName() :"" %>"
					   required>	
			</td>
		</tr>
		
		<tr>
			<td>Email</td>
			
			<td>
				<input type="email"
					   name="email"
					   value="<%= teacher != null ? teacher.getEmail() :"" %>"
					   required>	
			</td>
		</tr>
		
		<tr>
			<td></td>
			
			<td>
				<input type="submit"
				       value="<%= teacher != null ? "Update Teacher:" : "Save Teacher" %>">
			</td>
			
		</tr>
		
	</table>
	
	</form>
	
	<hr>
	
	<h3>Teacher List</h3>
	
	<table border="1">
	
		<tr>
			<th>ID</th>
			<th>Teacher's Name</th>
			<th>Email</th>
			<th>Actions</th>
		</tr>
		
	<%
	
		if(teachers != null){
			for (Teacher teacherItem : teachers){
	%>		
	
	
	<tr>
	
	<td>
		<%= teacherItem.getTeacherId() %>
	</td>
	
	<td>
		<%= teacherItem.getTeacherName() %>
	</td>
	
	<td>
		<%= teacherItem.getEmail() %>
	</td>
	
	<td>
	
		<a href="${pageContext.request.contextPath}/teachers?action=edit&id=<%= teacherItem.getTeacherId() %>">Edit</a>
	
		|
		
		<a href="${pageContext.request.contextPath}/teachers?action=delete&id=<%= teacherItem.getTeacherId() %>">Delete</a>
		
	</td>
	</tr>
		
	<%
			}
		}
	%>		
	
	</table>
	
	<br>
	
	<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>