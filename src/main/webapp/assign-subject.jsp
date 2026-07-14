<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %> 
<%@ page import="com.asiphe.model.ClassSubject" %> 
<%@ page import="com.asiphe.model.SchoolClass" %> 
<%@ page import="com.asiphe.model.Subject" %> 

<%

	List<ClassSubject> assignments = 
			(List<ClassSubject>)request.getAttribute("assignments");
	
	List<SchoolClass> classes = 
			(List<SchoolClass>)request.getAttribute("classes");
	
	List<Subject> subjects = 
			(List<Subject>)request.getAttribute("subjects");

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Assign Subjects</title>
</head>
<body>

	<h2>Assign Subjects To Classes</h2>
	
	<a href="dashboard.jsp">Back to Dashboard</a>
	
	<hr>
	
	<form action="${pageContext.request.contextPath}/class-subjects" method="post">
	
		Class:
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
		<br><br>
		
		Subject:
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
		<br><br>
		
		<input type="submit"
		       value="Assign Subject">

	</form>
	<hr>
	
	<h3>Current Assignments</h3>
	
	<table border="1">
	
		<tr>
			<th>ID</th>
			<th>Class</th>
			<th>Subject</th>
			<th>Actions</th>
		</tr>
		
		<%
			if(assignments != null){
				for(ClassSubject assignment : assignments){
		%>	
		
		<tr>
		
			<td>
				<%= assignment.getId() %>
			</td>
			
			<td>
				<%= assignment.getSchoolClass().getClassName() %>
			</td>
			
			<td>
				<%= assignment.getSubject().getSubjectName() %>
			</td>	
			
			<td>
				<a
				href="${pageContext.request.contextPath}/class-subjects?action=delete&id=<%= assignment.getId() %>">
					Remove </a> 
			</td>
		</tr>
		
		<%
				}
			}
		%>			
	</table>
		
		
		<a href="dashboard.jsp">Back to Dashboard</a>	
</body>
</html>