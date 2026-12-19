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

					<h2 class="text-center mb-4">Login Form</h2>

					<form method="post" action="LoginController">

						<!-- Username -->
						<div class="mb-3">

							<label class="form-label">Username</label> <input type="text"
								class="form-control" name="username" placeholder="Enter Username" required>

						</div>


						<!-- Password -->
						<div class="mb-3">

							<label class="form-label">Password</label> <input type="password"
								class="form-control" name="password" placeholder="Enter Password" required>

						</div>




						<!-- Submit Button -->
						<div class="d-grid">

							<button type="submit" class="btn btn-success">Login</button>
							<a href="./index.jsp">New User</a>

						</div>

					</form>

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
