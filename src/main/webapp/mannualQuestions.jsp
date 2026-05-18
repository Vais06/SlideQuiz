	<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%
	    Integer maxQ = (Integer) session.getAttribute("maxQuestions");
	    Integer currQ = (Integer) session.getAttribute("currentQuestion");
	
	    if (maxQ == null || currQ == null) {
	        response.sendRedirect("hostDashboard.jsp");
	        return;
	    }
	
	    if (currQ >= maxQ) {
	        response.sendRedirect("hostDashboard.jsp");
	        return;
	    }
	%>
	
	<html>
	<head>
	    <title>Add Question</title>
	</head>
	<body>
	
	<h3>Question <%= (currQ + 1) %> of <%= maxQ %></h3>
	
	<form action="AddQuestionServlet" method="post">
	
	    Question:<br>
	    <textarea name="question" required></textarea><br><br>
	
	    Option 1:<br>
	    <input type="text" name="opt1" required><br>
	
	    Option 2:<br>
	    <input type="text" name="opt2" required><br>
	
	    Option 3:<br>
	    <input type="text" name="opt3" required><br>
	
	    Option 4:<br>
	    <input type="text" name="opt4" required><br><br>
	
	    Correct Option (1–4):<br>
	    <input type="number" name="correct" min="1" max="4" required><br><br>
	
	    <button type="submit">Save & Next</button>
	
	</form>
	
	</body>
	</html>
