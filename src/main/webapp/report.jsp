<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="java.util.List" %>    
<%@ page import="com.asiphe.model.*" %> 

<%
	
	List<SchoolClass> classes = (List<SchoolClass>) request.getAttribute("classes");
	
	SchoolClass selectedClass = (SchoolClass) request.getAttribute("selectedClass");


%>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Class Report</title>
</head>
<body>

	<h2>Class Report</h2>
	
	<a href="dashboard.jsp">Dashboard</a>
	<hr>
	
	<form action="${pageContext.request.contextPath}/reports" method="get">
	
		Selected Class:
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
		
		<input type="submit"
			   value="Generate Report">
	
	</form>
	<hr>
	<%
		if(selectedClass != null){
	%>
	
	<h3>
		Class:
		<%= selectedClass.getClassName() %>
	</h3>
	<hr>
	
	<h3>Students</h3>
	
	<table border="1">
	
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
		
			<td>
				<%= student.getStudentId() %>
			</td>	
			
			<td>
				<%= student.getFullName() %>
			</td>
			
			<td>
				<%= student.getEmail() %>
			</td>
		</tr>
		
		<%
				}
			}
		%>	
	
	</table>
	<hr>
	
	<h3>Subjects</h3>
	
	<table border="1">
	
		<tr>
			<th>ID</th>
			<th>Subject</th>
		</tr>	
		
		<%
			if(selectedClass.getClassSubject() != null){
				for(ClassSubject cs : selectedClass.getClassSubject()){
		%>
		
		<tr>
		
			<td>
				<%= cs.getSubject().getSubjectId() %>
			</td>
			
			<td>
				<%= cs.getSubject().getSubjectName() %>
			</td>	
		</tr>
		
		<%
				}
			}
		%>	
	</table>
	<hr>
	
	<h3>Teachers</h3>
	
	<table border="1">
	
		<tr>
			<th>Teacher</th>
			<th>Subject</th>
		</tr>
		
		<%
			if(selectedClass.getTeacherAssignment() != null){
				for(TeacherAssignment assignment : selectedClass.getTeacherAssignment()){
		%>	
		
		<tr>
		
			<td>
				<%= assignment.getTeacher().getTeacherName() %>
			</td>
			
			<td>
				<%= assignment.getSubject().getSubjectName() %>	
			</td>
		</tr>
		
		<%
				}
			}
		%>		
	</table>
	
	<%
		}
	%>
</body>
</html>