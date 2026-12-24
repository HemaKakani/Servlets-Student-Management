<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.dao.StudentDAO, com.model.Student, java.util.List"%>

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

	<%@ include file="Nav.jsp"%>


	<!-- Main Container -->
	<div class="container-fluid mt-5">

		<div class="row">

			<!-- First 3 Empty Columns -->
			<div class="col-md-3"></div>


			<!-- Next 6 Columns - Registration Form -->
			<div class="col-md-6">

				<div class="card shadow p-4">

					<h2 class="text-center mb-4">ADMIN PAGE</h2>
					<p>
						Welcome to Admin Page :
						<%=session.getAttribute("username")%></p>



				</div>

			</div>


			<!-- Last 3 Empty Columns -->
			<div class="col-md-3"></div>

		</div>

	</div>

	<%
	StudentDAO sd = new StudentDAO();
	String username = request.getParameter("u");
	Student s = sd.selectUsername(username);
	%>
	<div class="container-fluid mt-5">

		<div class="row">

			<div class="col-md-3"></div>

			<div class="col-md-6">
				<h1>EDIT STUDENT</h1>
				<form name="editform" method="post" action="EditController">

					<!-- Username -->
					<div class="mb-3">

						<label class="form-label">User Name</label> <input type="text"
							class="form-control" value=<%= s.getUsername() %> >

					</div>


					<!-- First Name -->
					<div class="mb-3">

						<label class="form-label">First Name</label> <input readonly type="text"
							class="form-control" name="username" value=<%= s.getFirstname() %> required>

					</div>


					<!-- Last Name -->
					<div class="mb-3">

						<label class="form-label">Last Name</label> <input type="text"
							class="form-control" value=<%= s.getLastname() %> required>

					</div>


					<!-- Password -->
					<div class="mb-3">

						<label class="form-label">Password</label> <input type="password"
							class="form-control" value="<%= s.getPassword() %> %>" required>

					</div>



					<!-- Submit Button -->
					<div class="d-grid">

						<button type="submit" class="btn btn-primary">Update</button>

					</div>
				</form>
			</div>

			<div class="col-md-3"></div>

		</div>

	</div>


	<%@ include file="Footer.jsp"%>



	<!-- Bootstrap 5 JavaScript -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
