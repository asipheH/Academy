<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Learner's Academy - Dashboard</title>
</head>
<body>
	<h1>Administration Dashboard</h1>
	
	<p>Welcome, 
	<strong><%= ((com.asiphe.model.admin)session.getAttribute("admin")).getUserName() %></strong>
	</p>
	
	<hr>
	
	<h3>Menu</h3>
	
	<ul>
		<li>
			<a href="${pageContext.request.contextPath}/students">Manage Students</a>
		</li>
		
		<li>
			<a href="${pageContext.request.contextPath}/teachers">Manage Teachers</a>
		</li>
		
		<li>
			<a href="${pageContext.request.contextPath}/subjects">Manage Subjects</a>
		</li>
		
		<li>
			<a href="${pageContext.request.contextPath}/classes">Manage Classes</a>
		</li>
		
		<li>
			<a href="${pageContext.request.contextPath}/class-subjects">Assign Subjects to Classes</a>
		</li>
		
		<li>
			<a href="${pageContext.request.contextPath}/teacher-assignments">Assign Teachers to Classes</a>
		</li>
		
		<li>
			<a href="${pageContext.request.contextPath}/reports">View Class Report</a>
		</li>
		
		<li>
			<a href="${pageContext.request.contextPath}/logout">Logout</a>
		</li>
	</ul>
</body>
</html>