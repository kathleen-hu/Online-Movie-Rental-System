<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Movie Rental System - PA3 Starter</title>
<style>
:root {
	font-family: Arial, Helvetica, sans-serif;
	color: #202830;
	background: #f6f7f9;
}

* {
	box-sizing: border-box;
}

body {
	margin: 0;
}

header {
	background: #253b53;
	color: white;
	padding: 18px max(18px, calc(( 100% - 1000px)/2));
}

header h1 {
	font-size: 23px;
	margin: 0 0 5px;
}

header small {
	color: #dce7f3;
}

main {
	max-width: 1000px;
	padding: 22px 18px 45px;
	margin: auto;
}

.panel {
	background: white;
	padding: 20px;
	border: 1px solid #dde3e8;
	border-radius: 5px;
	margin-bottom: 16px;
}

h2 {
	font-size: 19px;
	margin: 0 0 16px;
}

h3 {
	font-size: 16px;
	margin: 0 0 12px;
}

button, input, select {
	font: inherit;
	padding: 9px 11px;
	border-radius: 4px;
}

button {
	border: 1px solid #2265a0;
	background: #2878b9;
	color: white;
	cursor: pointer;
}

button:hover {
	background: #175b92;
}

button.secondary {
	color: #253b53;
	background: white;
	border-color: #b9c6d1;
}

button.secondary:hover {
	background: #eef3f7;
}

button.danger {
	background: #a33b3b;
	border-color: #a33b3b;
}

button:disabled {
	cursor: not-allowed;
	opacity: .5;
}

input, select {
	border: 1px solid #b7c2ce;
	background: white;
}

.fields, .nav, .actions {
	display: flex;
	gap: 9px;
	flex-wrap: wrap;
	align-items: center;
}

.fields input {
	flex: 1 1 240px;
}

.nav {
	margin-bottom: 16px;
}

.nav button.active {
	background: #253b53;
	border-color: #253b53;
}

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	text-align: left;
	border: 1px solid #dee4ea;
	padding: 11px;
	font-size: 14px;
}

th {
	background: #eef2f5;
}

.table-wrap {
	overflow-x: auto;
}

.muted {
	color: #65717d;
	font-size: 14px;
}

.notice {
	color: #13552a;
	background: #eef8ef;
	padding: 10px;
	border: 1px solid #c8e6cc;
	margin: 0 0 14px;
	border-radius: 4px;
}

.hidden {
	display: none !important;
}

.topline {
	display: flex;
	gap: 12px;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
}

footer {
	font-size: 12px;
	color: #6d7681;
	text-align: center;
	margin: 24px 0;
}

@media ( max-width : 600px) {
	th, td {
		padding: 8px;
		font-size: 13px;
	}
	.panel {
		padding: 14px;
	}
}

.inline {
	display: inline-block;
	margin: 3px 3px 3px 0
}

.inline button {
	padding: 6px 9px;
	font-size: 13px
}

.empty {
	color: #65717d
}
</style>
</head>
<body>
	<header>
		<h1>Online Movie Rental System</h1>
		<small>CSE 305 PA3 — Simple JSP GUI (Java DAO Dummy Data)</small>
	</header>
	<main>
		<c:choose>
			<c:when test="${empty sessionScope.role}">
				<section class="panel">
					<h2>Login</h2>
					<form method="post" action="${pageContext.request.contextPath}/app"
						class="fields">
						<input type="hidden" name="action" value="login"> <input
							name="username" aria-label="Username" placeholder="Username"
							value="lewis" required> <input name="password"
							type="password" aria-label="Password" placeholder="Password"
							required>

						<button type="submit">Login</button>
					</form>
					<p class="muted">Demo login: lewis, victor, representative,
						manager. Password: 123 for all four users.</p>
				</section>
			</c:when>
			<c:otherwise>
				<section class="panel topline">
					<div>
						<strong>Welcome, <c:out value="${sessionScope.username}" />
							(<c:out value="${sessionScope.role}" />)
						</strong>
						<div class="muted">Connected to MySQL</div>
					</div>
					<form method="post" action="${pageContext.request.contextPath}/app">
						<input type="hidden" name="action" value="logout">
						<button type="submit" class="secondary">Logout</button>
					</form>
				</section>
				<nav class="nav">
					<c:choose>
						<c:when test="${sessionScope.role == 'customer'}">
							<a href="${pageContext.request.contextPath}/app?view=account"><button>My
									Account</button></a>
							<a href="${pageContext.request.contextPath}/app?view=movies"><button
									class="${view == 'movies' ? 'active' : ''}">Search
									Movies</button></a>
							<a href="${pageContext.request.contextPath}/app?view=queue"><button
									class="${view == 'queue' ? 'active' : ''}">My Queue</button></a>
							<a href="${pageContext.request.contextPath}/app?view=rentals"><button
									class="${view == 'rentals' ? 'active' : ''}">My
									Rentals</button></a>
							<a
								href="${pageContext.request.contextPath}/app?view=recommendations"><button
									class="${view == 'recommendations' ? 'active' : ''}">Recommendations</button></a>
						</c:when>
						<c:when test="${sessionScope.role == 'representative'}">
							<a href="${pageContext.request.contextPath}/app?view=customers"><button
									class="${view == 'customers' ? 'active' : ''}">Customers</button></a>
							<a href="${pageContext.request.contextPath}/app?view=movies"><button
									class="${view == 'movies' ? 'active' : ''}">Movie
									Search</button></a>
							<a href="${pageContext.request.contextPath}/app?view=accounts"><button>Accounts</button></a>
							<a href="${pageContext.request.contextPath}/app?view=orders"><button>Orders</button></a>
							<a href="${pageContext.request.contextPath}/app?view=employees"><button>Employees
									(Read Only)</button></a>
						</c:when>
						<c:otherwise>
							<a href="${pageContext.request.contextPath}/app?view=inventory"><button
									class="${view == 'inventory' ? 'active' : ''}">Movie
									Inventory</button></a>
							<a href="${pageContext.request.contextPath}/app?view=customers"><button
									class="${view == 'customers' ? 'active' : ''}">Customers</button></a>
							<a href="${pageContext.request.contextPath}/app?view=accounts"><button>Accounts</button></a>
							<a href="${pageContext.request.contextPath}/app?view=actors"><button>Actors</button></a>
							<a href="${pageContext.request.contextPath}/app?view=employees"><button>Employees</button></a>
							<a href="${pageContext.request.contextPath}/app?view=orders"><button>Orders</button></a>
						</c:otherwise>
					</c:choose>
				</nav>
				<div class="panel">
    <h3>Help</h3>

    <form method="get" action="${pageContext.request.contextPath}/app">
        <input type="hidden" name="view" value="${view}">

        <select name="help">
            <option value="">Select a help topic</option>

            <c:if test="${sessionScope.role == 'customer'}">
                <option value="account">My Account</option>
                <option value="search">Searching for Movies</option>
                <option value="queue">Managing Your Queue</option>
                <option value="rentals">Renting and Returning Movies</option>
                <option value="ratings">Rating Movies</option>
                <option value="plans">Subscription Plans</option>
                <option value="recommendations">Movie Recommendations</option>
            </c:if>

            <c:if test="${sessionScope.role == 'representative'}">
                <option value="customers">Managing Customers</option>
                <option value="accounts">Opening Accounts</option>
                <option value="orders">Recording Orders</option>
                <option value="mailing">Mailing Lists and Suggestions</option>
                <option value="employees">Employee Information</option>
            </c:if>

            <c:if test="${sessionScope.role == 'manager'}">
                <option value="inventory">Managing Movies</option>
                <option value="actors">Managing Actors</option>
                <option value="employees">Managing Employees</option>
                <option value="customers">Managing Customers</option>
                <option value="reports">Viewing Reports</option>
            </c:if>
        </select>

        <button type="submit">View Help</button>
    </form>

    <c:if test="${sessionScope.role == 'customer'}">
        <c:choose>
            <c:when test="${param.help == 'account'}">
                <p>Open My Account to view your personal information, last four digits of your credit card number and subscription plan</p>
            </c:when>
            <c:when test="${param.help == 'search'}">
                <p>Search for movies by title, genre or actor. Use commas to enter multiple keywords or actor names.</p>
            </c:when>
            <c:when test="${param.help == 'queue'}">
                <p>Add movies to your queue from Search Movies. Use the queue buttons to change their order or remove movies.</p>
            </c:when>
            <c:when test="${param.help == 'rentals'}">
			<p>Rent movies from My Queue. Return movies from My Rentals. After returning a movie, the next available movie in your queue will be rented automatically if your rental plan allows it.</p>            </c:when>
            <c:when test="${param.help == 'ratings'}">
                <p>Open My Rentals to rate movies you have rented. Ratings must be between 1 and 5.</p>
            </c:when>
            <c:when test="${param.help == 'plans'}">
                <p>Lim: $10 per month, one movie at a time and two rentals per month.</p>
                <p>Unlim1: $15 per month, one movie at a time.</p>
                <p>Unlim2: $20 per month, two movies at a time.</p>
                <p>Unlim3: $25 per month, three movies at a time.</p>
            </c:when>
            <c:when test="${param.help == 'recommendations'}">
                <p>Open Recommendations to view personalized movie suggestions and popular movies.</p>
            </c:when>
        </c:choose>
    </c:if>

    <c:if test="${sessionScope.role == 'representative'}">
        <c:choose>
            <c:when test="${param.help == 'customers'}">
                <p>Open Customers to add, edit or delete customer information. Select a customer and click Load Customer to edit their existing information. Leave the new credit card field blank to keep the current card.</p>
            </c:when>
            <c:when test="${param.help == 'accounts'}">
                <p>Open Accounts to create an account for an existing customer and select a subscription plan.</p>
            </c:when>
            <c:when test="${param.help == 'orders'}">
                <p>Open Orders and enter the order ID, account number, movie ID and rental date to record an order.</p>
            </c:when>
            <c:when test="${param.help == 'mailing'}">
                <p>Open Customers to view the mailing list or select a customer to view personalized movie suggestions.</p>
            </c:when>
            <c:when test="${param.help == 'employees'}">
                <p>Open Employees to view employee information. Hourly rates are restricted to managers.</p>
            </c:when>
        </c:choose>
    </c:if>

    <c:if test="${sessionScope.role == 'manager'}">
        <c:choose>
            <c:when test="${param.help == 'inventory'}">
                <p>Open Movie Inventory to add, edit or delete movies and view available copies.</p>
            </c:when>
            <c:when test="${param.help == 'actors'}">
                <p>Open Actors to manage actor information and assign actors to movies.</p>
            </c:when>
            <c:when test="${param.help == 'employees'}">
                <p>Open Employees to add or delete employees, edit hourly rates and view the busiest customer representatives.</p>
            </c:when>
            <c:when test="${param.help == 'customers'}">
                <p>Open Customers to add or delete customers and view the most active customers.</p>
            </c:when>
            <c:when test="${param.help == 'reports'}">
                <p>Open Orders to view monthly sales and rental reports. Open Movie Inventory to view best-selling movies.</p>
            </c:when>
        </c:choose>
    </c:if>
</div>
				<c:if test="${not empty notice}">
					<p class="notice">
						<c:out value="${notice}" />
					</p>
				</c:if>
				<c:if test="${view == 'movies'}">
					<section class="panel">
						<h2>Search Movies</h2>
						<form method="get" action="${pageContext.request.contextPath}/app"
							class="fields" style="margin-bottom: 15px">
							<input type="hidden" name="view" value="movies"><input
								name="search" placeholder="Search by movie title or genre"
								value="<c:out value='${search}'/>" aria-label="Search movies">
							<input name="actor" placeholder="Actor name (e.g. Al Pacino)"
								value="<c:out value='${actor}'/>" aria-label="Actor name">
							<select name="genre" aria-label="Genre"><option value="">All
									genres</option>
								<option value="Action" ${genre == 'Action' ? 'selected' : ''}>Action</option>
								<option value="Comedy" ${genre == 'Comedy' ? 'selected' : ''}>Comedy</option>
								<option value="Drama" ${genre == 'Drama' ? 'selected' : ''}>Drama</option>
								<option value="Foreign" ${genre == 'Foreign' ? 'selected' : ''}>Foreign</option>
							</select>
							<button type="submit">Search</button>
							<a href="${pageContext.request.contextPath}/app?view=movies"><button
									type="button" class="secondary">Reset</button></a>
						</form>
						<div class="table-wrap">
							<table>
								<thead>
									<tr>
										<th>ID</th>
										<th>Title</th>
										<th>Genre</th>
										<th>Rating</th>
										<th>Available</th>
										<th>Action</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach items="${movies}" var="m">
										<tr>
											<td>${m.id}</td>
											<td><c:out value="${m.title}" /></td>
											<td><c:out value="${m.genre}" /></td>
											<td>${m.rating}</td>
											<td>${available[m.id] > 0 ? 'Yes' : 'No'}</td>
											<td><c:if test="${sessionScope.role == 'customer'}">
													<form method="post"
														action="${pageContext.request.contextPath}/app"
														class="inline">
														<input type="hidden" name="action" value="add"><input
															type="hidden" name="view" value="movies"><input
															type="hidden" name="movieId" value="${m.id}">
														<button type="submit" ${orderDao.inQueue(sessionScope.accountNo, m.id) ? 'disabled' : ''}>${orderDao.inQueue(sessionScope.accountNo, m.id) ? 'In queue' : 'Add to Queue'}</button>
													</form>
												</c:if></td>
										</tr>
									</c:forEach>
									<c:if test="${empty movies}">
										<tr>
											<td colspan="6">No movies found.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
						</div>
					</section>
				</c:if>
				<c:if test="${view == 'queue'}">
					<section class="panel">
						<h2>My Rental Queue</h2>
						<p class="muted">Movies you added to your queue. Availability
							is checked when you rent.</p>
						<div class="table-wrap">
							<table>
								<thead>
									<tr>
										<th>Order</th>
										<th>Title</th>
										<th>Action</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach items="${queue}" var="m" varStatus="s">
										<tr>
											<td>${s.count}</td>
											<td><c:out value="${m.title}" /></td>
											<td>
												<form method="post"
													action="${pageContext.request.contextPath}/app"
													class="inline">
													<input type="hidden" name="action" value="up"><input
														type="hidden" name="view" value="queue"><input
														type="hidden" name="movieId" value="${m.id}">
													<button type="submit" class="secondary"
														${s.first ? "disabled" : ""}>Up</button>
												</form>
												<form method="post"
													action="${pageContext.request.contextPath}/app"
													class="inline">
													<input type="hidden" name="action" value="down"><input
														type="hidden" name="view" value="queue"><input
														type="hidden" name="movieId" value="${m.id}">
													<button type="submit" class="secondary"
														${s.last ? "disabled" : ""}>Down</button>
												</form>
												<form method="post"
													action="${pageContext.request.contextPath}/app"
													class="inline">
													<input type="hidden" name="action" value="rent"><input
														type="hidden" name="view" value="queue"><input
														type="hidden" name="movieId" value="${m.id}">
													<button type="submit" class="">Rent</button>
												</form>
												<form method="post"
													action="${pageContext.request.contextPath}/app"
													class="inline">
													<input type="hidden" name="action" value="remove"><input
														type="hidden" name="view" value="queue"><input
														type="hidden" name="movieId" value="${m.id}">
													<button type="submit" class="secondary">Remove</button>
												</form>
											</td>
										</tr>
									</c:forEach>
									<c:if test="${empty queue}">
										<tr>
											<td colspan="3">Your queue is empty.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
						</div>
					</section>
				</c:if>
				<c:if test="${view == 'rentals'}">
    <section class="panel">
        <h2>My Rentals</h2>

        <h3>Currently Rented</h3>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Movie</th>
                        <th>Rental Date</th>
                        <th>Action</th>
                        <th>Rate Movie</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${active}" var="r">
                        <tr>
                            <td><c:out value="${movieTitles[r.movieId]}" /></td>
                            <td>${r.dateTime}</td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/app">
                                    <input type="hidden" name="action" value="return">
                                    <input type="hidden" name="view" value="rentals">
                                    <input type="hidden" name="orderId" value="${r.orderId}">
                                    <button type="submit">Return</button>
                                </form>
                            </td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/app">
                                    <input type="hidden" name="action" value="rateMovie">
                                    <input type="hidden" name="view" value="rentals">
                                    <input type="hidden" name="movieId" value="${r.movieId}">
                                    <input type="number" name="rating" min="1" max="5" required>
                                    <button type="submit">Rate</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty active}">
                        <tr>
                            <td colspan="4">You have no active rentals.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <h3 style="margin-top: 24px">Rental History</h3>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Movie</th>
                        <th>Rental Date</th>
                        <th>Returned Date</th>
                        <th>Rate Movie</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${history}" var="r">
                        <tr>
                            <td><c:out value="${movieTitles[r.movieId]}" /></td>
                            <td>${r.dateTime}</td>
                            <td>${r.returnDate}</td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/app">
                                    <input type="hidden" name="action" value="rateMovie">
                                    <input type="hidden" name="view" value="rentals">
                                    <input type="hidden" name="movieId" value="${r.movieId}">
                                    <input type="number" name="rating" min="1" max="5" required>
                                    <button type="submit">Rate</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty history}">
                        <tr>
                            <td colspan="4">No rental history.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </section>
</c:if>
				<c:if test="${view == 'recommendations'}">
    <section class="panel">
        <h2>Personalized Movie Recommendations</h2>

        <p class="muted">Recommendations based on your rental history and customers with similar rental histories.</p>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Genre</th>
                        <th>Rating</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${recommendations}" var="m">
                        <tr>
                            <td><c:out value="${m.title}"/></td>
                            <td><c:out value="${m.genre}"/></td>
                            <td>${m.rating}</td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty recommendations}">
                        <tr>
                            <td colspan="3">No personalized recommendations available.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </section>

    <section class="panel">
        <h2>Best-Selling Movies</h2>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Title</th>
                        <th>Genre</th>
                        <th>Rental Count</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${bestSellers}" var="m">
                        <tr>
                            <td>${m.popularityRank}</td>
                            <td><c:out value="${m.title}"/></td>
                            <td><c:out value="${m.genre}"/></td>
                            <td>${m.rentalCount}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </section>
</c:if>
				<c:if test="${view == 'customers'}">
    <section class="panel">
        <h2>Customer Management</h2>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
<th>Customer ID</th>
<th>Name</th>
<th>Email</th>
<th>Telephone</th>
<c:if test="${sessionScope.role == 'representative'}">
    <th>Credit Card</th>
</c:if>
<th>Rating</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${customers}" var="c">
                        <tr>
                            <td><c:out value="${c.customerId}" /></td>
                            <td><c:out value="${c.name}" /></td>
                            <td><c:out value="${c.email}" /></td>
                            <td><c:out value="${c.telephone}" /></td>
<c:if test="${sessionScope.role == 'representative'}">
    <td><c:out value="${c.creditCardNumber}" /></td>
</c:if>
<td><c:out value="${c.rating}" /></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </section>

    <c:if test="${role == 'representative' || role == 'manager'}">
        <section class="panel">
            <h2>Add Customer</h2>

            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="customers" />
                <input type="hidden" name="action" value="addCustomer" />

                <input type="number" name="personId" placeholder="Person ID" required />
                <input type="text" name="customerId" placeholder="Customer ID" maxlength="11" required />
                <input type="text" name="firstName" placeholder="First Name" maxlength="50" />
                <input type="text" name="lastName" placeholder="Last Name" maxlength="50" />
                <input type="text" name="address" placeholder="Address" maxlength="50" />
                <input type="text" name="city" placeholder="City" maxlength="50" />
                <input type="text" name="state" placeholder="State" maxlength="2" />
                <input type="text" name="zipCode" placeholder="ZIP Code" maxlength="10" />
                <input type="text" name="telephone" placeholder="Telephone" maxlength="15" />
                <input type="text" name="email" placeholder="Email" maxlength="50" />
                <input type="text" name="creditCardNumber" placeholder="Credit Card Number" maxlength="19" />
                <input type="number" name="rating" placeholder="Rating" min="1" max="5" required />

                <button type="submit">Add Customer</button>
            </form>
        </section>

        <c:if test="${sessionScope.role == 'representative'}">
    <section class="panel">
        <h2>Edit Customer</h2>

        <form method="get" action="${pageContext.request.contextPath}/app" class="fields">
            <input type="hidden" name="view" value="customers" />

            <select name="editCustomerId" required>
                <c:forEach items="${customers}" var="c">
                    <option value="<c:out value='${c.customerId}'/>">
                        <c:out value="${c.name}" />
                    </option>
                </c:forEach>
            </select>

            <button type="submit">Load Customer</button>
        </form>

        <c:if test="${not empty editCustomer}">
            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="customers" />
                <input type="hidden" name="action" value="editCustomer" />
                <input type="hidden" name="customerId" value="<c:out value='${editCustomer.customerId}'/>" />

                <label>First Name</label>
                <input type="text" name="firstName" maxlength="50" value="<c:out value='${editCustomer.firstName}'/>" />

                <label>Last Name</label>
                <input type="text" name="lastName" maxlength="50" value="<c:out value='${editCustomer.lastName}'/>" />

                <label>Address</label>
                <input type="text" name="address" maxlength="50" value="<c:out value='${editCustomer.address}'/>" />

                <label>City</label>
                <input type="text" name="city" maxlength="50" value="<c:out value='${editCustomer.city}'/>" />

                <label>State</label>
                <input type="text" name="state" maxlength="2" value="<c:out value='${editCustomer.state}'/>" />

                <label>ZIP Code</label>
                <input type="text" name="zipCode" maxlength="10" value="<c:out value='${editCustomer.zipCode}'/>" />

                <label>Telephone</label>
                <input type="text" name="telephone" maxlength="15" value="<c:out value='${editCustomer.telephone}'/>" />

                <label>Email</label>
                <input type="text" name="email" maxlength="50" value="<c:out value='${editCustomer.email}'/>" />

                <label>Rating</label>
                <input type="number" name="rating" min="1" max="5" value="<c:out value='${editCustomer.rating}'/>" required />

                <label>Current Credit Card</label>
                <p><c:out value="${editCustomer.creditCardNumber}" /></p>

                <label>New Credit Card Number</label>
                <input type="password" name="creditCardNumber" maxlength="19" placeholder="Leave blank to keep current card" />

                <button type="submit">Edit Customer</button>
            </form>
        </c:if>
    </section>
</c:if>

        <section class="panel">
            <h2>Delete Customer</h2>

            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="customers" />
                <input type="hidden" name="action" value="deleteCustomer" />

                <input type="text" name="customerId" placeholder="Customer ID" maxlength="11" required />

                <button type="submit">Delete Customer</button>
            </form>
        </section>
    </c:if>

    <c:if test="${role == 'representative'}">
        <section class="panel">
            <h2>Customer Mailing List</h2>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Customer ID</th>
                            <th>Name</th>
                            <th>Address</th>
                            <th>City</th>
                            <th>State</th>
                            <th>ZIP Code</th>
                            <th>Email</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${mailingList}" var="c">
                            <tr>
                                <td><c:out value="${c.customerId}" /></td>
                                <td><c:out value="${c.name}" /></td>
                                <td><c:out value="${c.address}" /></td>
                                <td><c:out value="${c.city}" /></td>
                                <td><c:out value="${c.state}" /></td>
                                <td><c:out value="${c.zipCode}" /></td>
                                <td><c:out value="${c.email}" /></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="panel">
            <h2>Movie Suggestions for a Customer</h2>

            <form method="get" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="customers" />

                <select name="customerId" required>
                    <c:forEach items="${customers}" var="c">
                        <option value="${c.customerId}">
                            <c:out value="${c.name}" />
                        </option>
                    </c:forEach>
                </select>

                <button type="submit">Generate Suggestions</button>
            </form>

            <c:if test="${not empty selectedCustomerId}">
                <p>Customer ID: <c:out value="${selectedCustomerId}" /></p>

                <c:if test="${empty customerSuggestions}">
                    <p class="muted">No movie suggestions available.</p>
                </c:if>

                <c:if test="${not empty customerSuggestions}">
                    <div class="table-wrap">
                        <table>
                            <thead>
                                <tr>
                                    <th>Title</th>
                                    <th>Genre</th>
                                    <th>Rating</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${customerSuggestions}" var="m">
                                    <tr>
                                        <td><c:out value="${m.title}" /></td>
                                        <td><c:out value="${m.genre}" /></td>
                                        <td><c:out value="${m.rating}" /></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:if>
            </c:if>
        </section>
    </c:if>

    <c:if test="${role == 'manager'}">
        <section class="panel">
            <h2>Most Active Customers</h2>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Customer ID</th>
                            <th>Name</th>
                            <th>Total Rentals</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${mostActiveCustomers}" var="c">
                            <tr>
                                <td><c:out value="${c.customerId}" /></td>
                                <td><c:out value="${c.name}" /></td>
                                <td><c:out value="${c.totalRentals}" /></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </section>
    </c:if>
</c:if>
				<c:if test="${view == 'account'}">
					<section class="panel">
						<h2>My Account</h2>
						<c:if test="${not empty myAccount}">
							<table>
								<tr>
									<th>Name</th>
									<td><c:out value="${myCustomer.name}" /></td>
								</tr>
								<tr>
									<th>Email</th>
									<td><c:out value="${myCustomer.email}" /></td>
								<tr>
    <th>Credit Card</th>
    <td><c:out value="${myCustomer.creditCardNumber}" /></td>
</tr>
								</tr>
								<tr>
									<th>Account #</th>
									<td>${myAccount.accountNo}</td>
								</tr>
								<tr>
									<th>Account Type</th>
									<td><c:out value="${myAccount.accountType}" /></td>
								</tr>
								<tr>
									<th>Opened</th>
									<td><c:out value="${myAccount.dateOpened}" /></td>
								</tr>
							</table>
						</c:if>
					</section>
				</c:if>
				<c:if test="${view == 'accounts'}">
    <section class="panel">
        <h2>Accounts</h2>

        <table>
            <tr>
                <th>Account #</th>
                <th>Customer ID</th>
                <th>Type</th>
                <th>Opened</th>
                <th>Movie ID</th>
            </tr>

            <c:forEach var="a" items="${accounts}">
                <tr>
                    <td>${a.accountNo}</td>
                    <td><c:out value="${a.customerId}" /></td>
                    <td><c:out value="${a.accountType}" /></td>
                    <td>${a.dateOpened}</td>
                    <td>${a.movieId}</td>
                </tr>
            </c:forEach>
        </table>
    </section>

    <c:if test="${role == 'representative'}">
        <section class="panel">
            <h2>Open Account</h2>

            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="accounts" />
                <input type="hidden" name="action" value="openAccount" />

                <input type="number" name="accountNo" placeholder="Account Number" required />

                <select name="customerId" required>
                    <c:forEach items="${customers}" var="c">
                        <option value="${c.customerId}">
                            <c:out value="${c.name}" />
                        </option>
                    </c:forEach>
                </select>

                <select name="accountType" required>
                    <option value="Lim">Lim</option>
                    <option value="Unlim1">Unlim1</option>
                    <option value="Unlim2">Unlim2</option>
                    <option value="Unlim3">Unlim3</option>
                </select>

                <input type="date" name="dateOpened" required />

                <button type="submit">Open Account</button>
            </form>
        </section>
    </c:if>
</c:if>
				<c:if test="${view == 'actors'}">
    <section class="panel">
        <h2>Actors</h2>
        <table>
            <tr>
                <th>Actor ID</th>
                <th>Name</th>
                <th>Gender</th>
                <th>Age</th>
                <th>Movie ID</th>
                <th>Movie Title</th>
                <th>Rating</th>
            </tr>
            <c:forEach var="a" items="${actors}">
                <tr>
                    <td>${a.actorId}</td>
                    <td><c:out value="${a.name}" /></td>
                    <td>${a.gender}</td>
                    <td>${a.age}</td>
                    <td>${a.movieId}</td>
                    <td><c:out value="${movieTitles[a.movieId]}" /></td>
                    <td>${a.rating}</td>
                </tr>
            </c:forEach>
        </table>
    </section>

    <section class="panel">
        <h2>Add Actor</h2>
        <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
            <input type="hidden" name="view" value="actors">
            <input type="hidden" name="action" value="addActor">

            <label>Actor ID</label>
            <input type="number" name="actorId" required>

            <label>Actor Name</label>
            <input type="text" name="actorName" maxlength="50" required>

            <label>Gender</label>
            <select name="gender" required>
                <option value="M">M</option>
                <option value="F">F</option>
            </select>

            <label>Age</label>
            <input type="number" name="age" min="0" required>

            <label>Rating</label>
            <input type="number" name="rating" min="1" max="5" required>

            <button type="submit">Add Actor</button>
        </form>
    </section>

    <section class="panel">
        <h2>Edit Actor</h2>
        <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
            <input type="hidden" name="view" value="actors">
            <input type="hidden" name="action" value="editActor">

            <label>Actor ID</label>
            <input type="number" name="actorId" required>

            <label>Age</label>
            <input type="number" name="age" min="0" required>

            <label>Rating</label>
            <input type="number" name="rating" min="1" max="5" required>

            <button type="submit">Edit Actor</button>
        </form>
    </section>

    <section class="panel">
        <h2>Delete Actor</h2>
        <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
            <input type="hidden" name="view" value="actors">
            <input type="hidden" name="action" value="deleteActor">

            <label>Actor ID</label>
            <input type="number" name="actorId" required>

            <button type="submit">Delete Actor</button>
        </form>
    </section>

    <section class="panel">
        <h2>Manage Movie Actors</h2>
        <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
            <input type="hidden" name="view" value="actors">

            <label>Movie ID</label>
            <input type="number" name="movieId" required>

            <label>Actor ID</label>
            <input type="number" name="actorId" required>

            <button type="submit" name="action" value="addActorToMovie">Add Actor to Movie</button>
            <button type="submit" name="action" value="removeActorFromMovie">Remove Actor from Movie</button>
        </form>
    </section>
</c:if>
				<c:if test="${view == 'employees'}">
    <section class="panel">
        <h2>Employees</h2>

        <div class="table-wrap">
            <table>
                <tr>
                    <th>SSN</th>
                    <th>Person ID</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>City</th>
                    <th>State</th>
                    <th>ZIP Code</th>
                    <th>Telephone</th>
                    <th>Start Date</th>
                    <th>Manager</th>

                    <c:if test="${sessionScope.role == 'manager'}">
                        <th>Hourly Rate</th>
                    </c:if>
                </tr>

                <c:forEach var="e" items="${employees}">
                    <tr>
                        <td><c:out value="${e.ssn}" /></td>
                        <td>${e.personId}</td>
                        <td><c:out value="${e.name}" /></td>
                        <td><c:out value="${e.address}" /></td>
                        <td><c:out value="${e.city}" /></td>
                        <td><c:out value="${e.state}" /></td>
                        <td><c:out value="${e.zipCode}" /></td>
                        <td><c:out value="${e.telephone}" /></td>
                        <td>${e.startDate}</td>
                        <td>${e.manager ? 'Yes' : 'No'}</td>

                        <c:if test="${sessionScope.role == 'manager'}">
                            <td>$${e.hourlyRate}</td>
                        </c:if>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </section>

    <c:if test="${sessionScope.role == 'manager'}">
        <section class="panel">
            <h2>Add Employee</h2>

            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="employees" />
                <input type="hidden" name="action" value="addEmployee" />

                <input type="number" name="personId" placeholder="Person ID" required />
                <input type="text" name="ssn" placeholder="SSN" maxlength="11" required />
                <input type="text" name="firstName" placeholder="First Name" maxlength="50" />
                <input type="text" name="lastName" placeholder="Last Name" maxlength="50" />
                <input type="text" name="address" placeholder="Address" maxlength="50" />
                <input type="text" name="city" placeholder="City" maxlength="50" />
                <input type="text" name="state" placeholder="State" maxlength="2" />
                <input type="text" name="zipCode" placeholder="ZIP Code" maxlength="10" />
                <input type="text" name="telephone" placeholder="Telephone" maxlength="15" />
                <input type="date" name="startDate" />
                <input type="number" name="hourlyRate" placeholder="Hourly Rate" min="0" required />

                <select name="employeeType" required>
                    <option value="Manager">Manager</option>
                    <option value="CustomerRepresentative">Customer Representative</option>
                </select>

                <button type="submit">Add Employee</button>
            </form>
        </section>

        <section class="panel">
            <h2>Edit Employee</h2>

            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="employees" />
                <input type="hidden" name="action" value="editEmployee" />

                <input type="text" name="ssn" placeholder="SSN" maxlength="11" required />
                <input type="number" name="hourlyRate" placeholder="New Hourly Rate" min="0" required />

                <button type="submit">Edit Employee</button>
            </form>
        </section>

        <section class="panel">
            <h2>Delete Employee</h2>

            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="employees" />
                <input type="hidden" name="action" value="deleteEmployee" />

                <input type="text" name="ssn" placeholder="SSN" maxlength="11" required />

                <button type="submit">Delete Employee</button>
            </form>
        </section>

        <section class="panel">
            <h2>Busiest Customer Representatives</h2>

            <table>
                <tr>
                    <th>SSN</th>
                    <th>Name</th>
                    <th>Orders Handled</th>
                </tr>

                <c:forEach var="e" items="${busiestRepresentatives}">
                    <tr>
                        <td><c:out value="${e.ssn}" /></td>
                        <td><c:out value="${e.name}" /></td>
                        <td>${e.ordersHandled}</td>
                    </tr>
                </c:forEach>
            </table>
        </section>
    </c:if>
</c:if>
				<c:if test="${view == 'orders'}">
    <section class="panel">
        <h2>Orders</h2>

        <div class="table-wrap">
            <table>
                <tr>
                    <th>Order ID</th>
                    <th>Account</th>
                    <th>Movie ID</th>
                    <th>Movie Title</th>
                    <th>Ordered</th>
                    <th>Returned</th>
                </tr>

                <c:forEach var="o" items="${orders}">
                    <tr>
                        <td>${o.orderId}</td>
                        <td>${o.accountNo}</td>
                        <td>${o.movieId}</td>
                        <td><c:out value="${movieTitles[o.movieId]}" /></td>
                        <td>${o.dateTime}</td>
                        <td>${empty o.returnDate ? 'Not returned' : o.returnDate}</td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </section>

    <c:if test="${sessionScope.role == 'representative'}">
        <section class="panel">
            <h2>Record Order</h2>

            <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
                <input type="hidden" name="view" value="orders">
                <input type="hidden" name="action" value="recordOrder">

                <label>Order ID</label>
                <input type="number" name="orderId" required>

                <label>Account Number</label>
                <input type="number" name="accountNo" required>

                <label>Movie ID</label>
                <input type="number" name="movieId" required>

                <label>Order Date and Time</label>
                <input type="datetime-local" name="dateTime" required>

                <button type="submit">Record Order</button>
            </form>
        </section>
    </c:if>
    <c:if test="${sessionScope.role == 'manager'}">

    <section class="panel">
        <h2>Monthly Sales Report</h2>

        <form method="get" action="${pageContext.request.contextPath}/app" class="fields">

            <input type="hidden" name="view" value="orders">

            <label>Month</label>
            <input type="month" name="month" value="${selectedMonth}" required>

            <button type="submit">View Sales</button>
        </form>

        <c:if test="${not empty selectedMonth}">
            <p>Report Month: ${selectedMonth}</p>
            <p>Estimated Monthly Income: $<fmt:formatNumber value="${monthlySales}" minFractionDigits="2" maxFractionDigits="2"/></p>
        </c:if>

    </section>

    <section class="panel">
        <h2>Rentals by Movie Name</h2>

        <form method="get" action="${pageContext.request.contextPath}/app" class="fields">

            <input type="hidden" name="view" value="orders">
            <input type="hidden" name="reportType" value="name">

            <label>Movie Name</label>
            <input type="text" name="movieName" maxlength="100" required>

            <button type="submit">View Rentals</button>
        </form>
    </section>

    <section class="panel">
        <h2>Rentals by Movie Type</h2>

        <form method="get" action="${pageContext.request.contextPath}/app" class="fields">

            <input type="hidden" name="view" value="orders">
            <input type="hidden" name="reportType" value="type">

            <label>Movie Type</label>

            <select name="movieType">
                <option value="Comedy">Comedy</option>
                <option value="Drama">Drama</option>
                <option value="Action">Action</option>
                <option value="Foreign">Foreign</option>
            </select>

            <button type="submit">View Rentals</button>
        </form>
    </section>

    <section class="panel">
        <h2>Rentals by Customer Name</h2>

        <form method="get" action="${pageContext.request.contextPath}/app" class="fields">

            <input type="hidden" name="view" value="orders">
            <input type="hidden" name="reportType" value="customer">

            <label>First Name</label>
            <input type="text" name="firstName" maxlength="50" required>

            <label>Last Name</label>
            <input type="text" name="lastName" maxlength="50" required>

            <button type="submit">View Rentals</button>
        </form>
    </section>

    <c:if test="${not empty reportType}">

        <section class="panel">
            <h2>Rental Report Results</h2>

            <div class="table-wrap">
                <table>
                    <tr>
                        <th>Order ID</th>
                        <th>Account Number</th>
                        <th>Movie ID</th>
                        <th>Movie Name</th>
                        <th>Ordered</th>
                        <th>Returned</th>
                    </tr>

                    <c:forEach items="${rentalReport}" var="r">
                        <tr>
                            <td>${r.orderId}</td>
                            <td>${r.accountNo}</td>
                            <td>${r.movieId}</td>
                            <td><c:out value="${movieTitles[r.movieId]}"/></td>
                            <td>${r.dateTime}</td>
                            <td>${empty r.returnDate ? 'Not returned' : r.returnDate}</td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty rentalReport}">
                        <tr>
                            <td colspan="6">No matching rentals found.</td>
                        </tr>
                    </c:if>
                </table>
            </div>
        </section>

    </c:if>

</c:if>
</c:if>
				<c:if test="${view == 'inventory'}">
    <section class="panel">
        <h2>Movie Inventory</h2>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Genre</th>
                        <th>Distribution Fee</th>
                        <th>Total Copies</th>
                        <th>Copies Out</th>
                        <th>Available Copies</th>
                        <th>Rating</th>
                        <th>Actors</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${inventory}" var="m">
                        <tr>
                            <td>${m.id}</td>
                            <td><c:out value="${m.title}"/></td>
                            <td><c:out value="${m.genre}"/></td>
                            <td>${m.distributionFee}</td>
                            <td>${m.copiesAvailable}</td>
                            <td>${m.copiesOut}</td>
                            <td>${m.availableCopies}</td>
                            <td>${m.rating}</td>
                            <td><c:out value="${m.actors}"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </section>

    <section class="panel">
        <h2>Add or Edit Movie</h2>

        <form method="post" action="${pageContext.request.contextPath}/app" class="fields">

            <input type="hidden" name="view" value="inventory">

            <input type="number" name="movieId" placeholder="Movie ID" min="1" required>

            <input name="title" placeholder="Movie Title" maxlength="100" required>

            <select name="genre" required>
                <option value="Action">Action</option>
                <option value="Comedy">Comedy</option>
                <option value="Drama">Drama</option>
                <option value="Foreign">Foreign</option>
            </select>

            <input type="number" name="fee" placeholder="Distribution Fee" min="0" step="0.01" required>

            <input type="number" name="copies" placeholder="Total Copies" min="0" required>

            <input type="number" name="rating" placeholder="Rating (1-5)" min="1" max="5" required>

            <button type="submit" name="action" value="addMovie">Add Movie</button>

            <button type="submit" name="action" value="editMovie">Edit Movie</button>
        </form>
    </section>

    <section class="panel">
        <h2>Delete Movie</h2>

        <form method="post" action="${pageContext.request.contextPath}/app" class="fields">
            <input type="hidden" name="view" value="inventory">
            <input type="hidden" name="action" value="deleteMovie">

            <input type="number" name="movieId" placeholder="Movie ID" min="1" required>

            <button type="submit">Delete Movie</button>
        </form>
    </section>

    <section class="panel">
        <h2>Most Actively Rented Movies</h2>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Title</th>
                        <th>Genre</th>
                        <th>Rental Count</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${bestSellers}" var="m">
                        <tr>
                            <td>${m.popularityRank}</td>
                            <td><c:out value="${m.title}"/></td>
                            <td><c:out value="${m.genre}"/></td>
                            <td>${m.rentalCount}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </section>
</c:if>
				<div class="actions">
					<a
						href="${pageContext.request.contextPath}/app?view=${sessionScope.role == 'manager' ? 'inventory' : sessionScope.role == 'representative' ? 'customers' : 'account'}"><button
							class="secondary">Home</button></a>
					<c:if test="${not empty sessionScope.previousView}">
						<a
							href="${pageContext.request.contextPath}/app?view=${sessionScope.previousView}"><button
								class="secondary">Back</button></a>
					</c:if>
				</div>
			</c:otherwise>
		</c:choose>
		<footer>PA3 GUI demo • JSP + Servlet + Java DAO dummy data •
			No MySQL required</footer>
	</main>
</body>
</html>
