<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Participant </title>
</head>
<body>

<h2>Participant</h2>

<p>Welcome, <b>${sessionScope.username}</b></p>

<p>Your role: <b>${sessionScope.role}</b></p>

<br>

<a href="logout.jsp">Logout</a>

</body>
</html>
