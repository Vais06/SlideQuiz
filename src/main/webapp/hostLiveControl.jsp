<%@ page import="java.sql.*, utility.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String quizId = request.getParameter("quizid");
    if(quizId == null) { 
        response.sendRedirect("hostDashboard.jsp"); 
        return; 
    }

    int currentIndex = 0;
    int totalQuestions = 0;
    String status = "";

    try (Connection con = DBConnection.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT current_question_index, num_questions, status FROM quizzes WHERE quizid = ?");
        ps.setInt(1, Integer.parseInt(quizId));
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            currentIndex = rs.getInt("current_question_index");
            totalQuestions = rs.getInt("num_questions");
            status = rs.getString("status");
        }
    } catch(Exception e) { 
        e.printStackTrace(); 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Live Control Panel - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .control-card { background: white; padding: 40px; border-radius: 24px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); text-align: center; width: 400px; }
        .btn-next { background: var(--primary); color: white; border: none; padding: 15px 30px; border-radius: 12px; font-size: 1.1rem; font-weight: 700; cursor: pointer; width: 100%; margin-top: 20px; transition: 0.2s; }
        .btn-next:hover { background: #4338ca; }
        .status-badge { background: #ecfdf5; color: #10b981; padding: 5px 15px; border-radius: 20px; font-size: 0.8rem; font-weight: bold; text-transform: uppercase; }
        .progress-text { color: #6b7280; margin-top: 10px; font-size: 1.1rem; }
    </style>
</head>
<body>
    <div class="control-card">
        <span class="status-badge">● <%= status %></span>
        <h2>Quiz Control</h2>
        
        <% if ("COMPLETED".equals(status)) { %>
            <p class="progress-text">Quiz has ended!</p>
            <a href="leaderboard.jsp?quizid=<%= quizId %>" class="btn-next" style="text-decoration:none; display:block;">View Final Leaderboard</a>
        <% } else { %>
            <p class="progress-text">Question <strong><%= currentIndex %></strong> of <strong><%= totalQuestions %></strong></p>
            
            <form action="LiveUpdateServlet" method="post">
                <input type="hidden" name="quizid" value="<%= quizId %>">
                
                <button type="submit" class="btn-next">
                    <% 
                        if (currentIndex == 0) {
                            out.print("Start First Question");
                        } else if (currentIndex < totalQuestions) {
                            out.print("Next Question →");
                        } else {
                            out.print("Finish Quiz & Show Results");
                        }
                    %>
                </button>
            </form>
        <% } %>

        <a href="hostDashboard.jsp" style="display:block; margin-top:20px; color:#9ca3af; text-decoration:none; font-size: 0.9rem;">Return to Dashboard</a>
    </div>
</body>
</html>