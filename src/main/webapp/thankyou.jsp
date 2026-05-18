<%@ page import="java.sql.*, utility.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Get the quiz ID from the session
    Integer quizId = (Integer) session.getAttribute("active_quiz_id");
    if (quizId == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Finished - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f9fafb; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; padding: 20px; display: flex; flex-direction: column; align-items: center; }
        .card { background: white; padding: 40px; border-radius: 24px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); text-align: center; width: 100%; max-width: 500px; margin-bottom: 20px; }
        .leaderboard-container { background: white; width: 100%; max-width: 500px; border-radius: 20px; padding: 20px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .row { display: flex; justify-content: space-between; padding: 12px; border-bottom: 1px solid #f3f4f6; align-items: center; }
        .rank { font-weight: 800; color: var(--primary); width: 30px; }
        .name { flex-grow: 1; font-weight: 600; text-align: left; margin-left: 10px; }
        .score { background: #eef2ff; color: var(--primary); padding: 5px 12px; border-radius: 8px; font-weight: 700; }
        h1 { color: #111827; margin: 0; }
        .btn { background: #4f46e5; color: white; padding: 12px 25px; border-radius: 8px; text-decoration: none; display: inline-block; margin-top: 20px; font-weight: 600; }
    </style>
</head>
<body>
    <div class="card">
        <h1>🏆 Quiz Completed!</h1>
        <p>Great job! Here is how everyone performed:</p>
    </div>

    <div class="leaderboard-container">
        <h3 style="text-align:center;">Top Performers</h3>
        <%
            try (Connection con = DBConnection.getConnection()) {
                // Ensure the column name matches your users table (usually 'username')
                String sql = "SELECT u.username, COUNT(a.answerid) as total_score " +
                             "FROM users u " +
                             "JOIN answers a ON u.userid = a.userid " +
                             "WHERE a.quizid = ? AND a.is_correct = 1 " +
                             "GROUP BY u.userid " +
                             "ORDER BY total_score DESC LIMIT 10";
                
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, quizId);
                ResultSet rs = ps.executeQuery();
                
                int rank = 1;
                boolean hasData = false;
                
                while(rs.next()) {
                    hasData = true;
        %>
            <div class="row">
                <span class="rank">#<%= rank++ %></span>
                <span class="name"><%= rs.getString("username") %></span>
                <span class="score"><%= rs.getInt("total_score") %> pts</span>
            </div>
        <%
                } // End of while loop
                
                if (!hasData) {
                    out.println("<p style='text-align:center; color:#6b7280;'>No results to show yet.</p>");
                }
            } catch(Exception e) { 
                out.println("Error: " + e.getMessage());
                e.printStackTrace(); 
            }
        %>
        <div style="text-align:center; margin-top:20px;">
            <a href="index.jsp" class="btn">Back to Home</a>
        </div>
    </div>
</body>
</html>