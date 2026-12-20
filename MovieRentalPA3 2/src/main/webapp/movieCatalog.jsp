
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,model.Movie"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Movie Catalog (Servlet + DAO)</title>

<style>
body {
	font-family: Arial, sans-serif;
	max-width: 900px;
	margin: 36px auto;
	padding: 0 18px;
	color: #263747;
}

table {
	border-collapse: collapse;
	width: 100%;
}

th, td {
	border: 1px solid #ddd;
	padding: 10px;
	text-align: left;
}

th {
	background: #edf2f7;
}

a {
	color: #236da4;
}
</style>
</head>

<body>
	<h1>Movie Catalog</h1>

	<p>Example server-rendered view: MovieController → MovieDao
		(JDBC/MySQL) → JSP.</p>

	<table>
		<thead>
			<tr>
				<th>ID</th>
				<th>Title</th>
				<th>Genre</th>
				<th>Rating</th>
				<th>Copies</th>
			</tr>
		</thead>

		<tbody>
			<%
			for (Movie movie : (List<Movie>) request.getAttribute("movies")) {
			%>
			<tr>
				<td><%=movie.getId()%></td>
				<td><%=movie.getTitle()%></td>
				<td><%=movie.getGenre()%></td>
				<td><%=movie.getRating()%></td>
				<td><%=movie.getCopiesAvailable()%></td>
			</tr>
			<%
			}
			%>
		</tbody>
	</table>

	<p>
		<a href="<%=request.getContextPath()%>/app"> Back to Movie
			Rental GUI </a>
	</p>
</body>
</html>
