<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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

					<h2 class="text-center mb-4">DASHBOARD PAGE</h2>
					<p>Welcome to Contact Page : <%= session.getAttribute("username") %></p>
					<a href="./contact.jsp"> Contact </a>
					

				</div>

			</div>


			<!-- Last 3 Empty Columns -->
			<div class="col-md-3"></div>

		</div>

	</div>


	<%@ include file="Footer.jsp" %>
	


	<!-- Bootstrap 5 JavaScript -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
    