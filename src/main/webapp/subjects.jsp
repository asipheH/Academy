<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="java.util.List" %>    
<%@ page import="com.asiphe.model.Subject" %>

<%

	if(session.getAttribute("admin") == null){
		response.sendRedirect("login.jsp");
		return;
	}

	Subject subject = (Subject)request.getAttribute("subject"); 

	List<Subject> subjects = (List<Subject>) request.getAttribute("subjects");
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Subjects</title>
</head>
<body>

	<h2>Subject Management </h2>
	<a href="dashboard.jsp">Dashboard</a>
	<hr>
	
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
	
	<table>
	
		<tr>
			<td>Subject Name</td>
			
			<td>
				<input type="text"
					   name="subjectName"
					   value="<%= subject != null ? subject.getSubjectName() :"" %>"
					   required>	
			</td>
		</tr>
		
		<tr>
			<td>Description</td>
			
			<td>
				<input type="text"
					   name="description"
					   value="<%= subject != null ? subject.getDescription() :"" %>"
					   required>	
			</td>
		</tr>
		
		<tr>
			<td></td>
			
			<td>
				<input type="submit"
				       value="<%= subject != null ? "Update Subject:" : "Save Subject" %>">
			</td>
			
		</tr>
		
	</table>
	
	</form>
	
	<hr>
	
	<h3>Subject List</h3>
	
	<table border="1">
	
		<tr>
			<th>ID</th>
			<th>Subject's Name</th>
			<th>Description</th>
			<th>Actions</th>
		</tr>
		
	<%
	
		if(subjects != null){
			for (Subject subjectItem : subjects){
	%>		
	
	
	<tr>
	
	<td>
		<%= subjectItem.getSubjectId() %>
	</td>
	
	<td>
		<%= subjectItem.getSubjectName() %>
	</td>
	
	<td>
		<%= subjectItem.getDescription() %>
	</td>
	
	<td>
	
		<a href="${pageContext.request.contextPath}/subjects?action=edit&id=<%= subjectItem.getSubjectId() %>">Edit</a>
	
		|
		
		<a href="${pageContext.request.contextPath}/subjects?action=delete&id=<%= subjectItem.getSubjectId() %>">Delete</a>
		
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