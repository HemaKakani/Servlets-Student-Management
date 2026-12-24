<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.dao.StudentDAO, com.model.Student, java.util.List" %>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Registration Form</title>

<!-- Bootstrap 5 CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

		<%@ include file="Nav.jsp" %>
	

	<!-- Main Container -->
	<div class="container-fluid mt-5">

		<div class="row">

			<!-- First 3 Empty Columns -->
			<div class="col-md-3"></div>


			<!-- Next 6 Columns - Registration Form -->
			<div class="col-md-6">

				<div class="card shadow p-4">

					<h2 class="text-center mb-4">ADMIN PAGE</h2>
					<p>Welcome to Admin Page : <%= session.getAttribute("username") %></p>

					

				</div>

			</div>


			<!-- Last 3 Empty Columns -->
			<div class="col-md-3"></div>

		</div>

	</div>
	
	<%
		StudentDAO sd = new StudentDAO();
		List<Student> list = sd.getAllStudents();
	%>
	<div class="container-fluid mt-5">

		<div class="row">

			<div class="col-md-12">
				<table class="table table-striped">
					<tr>
						<th> USERNAME </th>
						<th> FIRSTNAME </th>
						<th> LASTNAME </th>
						<th> PASSWORD </th>
						<th colspan="2"> ACTION</th>
					</tr>
					<% for(Student s: list) { %>
					<tr>
						<td><%= s.getUsername() %> </td>
						<td> <%= s.getFirstname() %></td>
						<td><%= s.getLastname() %> </td>
						<td><%= s.getPassword() %> </td>
						<td><a href="EditStudent.jsp?un=<%= s.getUsername() %>" class="btn btn-primary">EDIT</a></td>
						<td><a href="DeleteController?un=<%= s.getUsername() %>" class="btn btn-danger">DELETE</a></td>
					</tr>
					<%} %>
				</table>
			</div>
			
		</div>
		
	</div>
	

	<%@ include file="Footer.jsp" %>



	<!-- Bootstrap 5 JavaScript -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
    