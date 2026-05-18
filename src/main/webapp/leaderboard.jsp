<%@ page import="java.sql.*, utility.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Try to get quizId from URL (Host) or Session (Participant)
    String quizIdParam = request.getParameter("quizid");
    Integer quizId = (quizIdParam != null) ? Integer.parseInt(quizIdParam) : (Integer) session.getAttribute("active_quiz_id");

    if (quizId == null) {
        out.println("<div style='text-align:center; padding:50px;'><h3>No active quiz found.</h3><a href='index.jsp'>Go Home</a></div>");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Leaderboard - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); padding: 40px; display: flex; justify-content: center; }
        .leaderboard-card { background: white; width: 100%; max-width: 500px; border-radius: 20px; padding: 30px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .row { display: flex; justify-content: space-between; padding: 15px; border-bottom: 1px solid #f3f4f6; align-items: center; }
        .rank { font-weight: 800; color: var(--primary); width: 40px; }
        .name { flex-grow: 1; font-weight: 600; text-align: left; margin-left:10px; }
        .score { background: #eef2ff; color: var(--primary); padding: 5px 15px; border-radius: 8px; font-weight: 700; }
        h1 { text-align: center; margin-bottom: 30px; }
        .btn-home { display: block; text-align: center; margin-top: 30px; color: #6b7280; text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <div class="leaderboard-card">
        <h1>🏆 Leaderboard</h1>
        
        <%
            try (Connection con = DBConnection.getConnection()) {
                // Fixed column name to 'username' based on common table structures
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
                    out.println("<p style='text-align:center; color:#6b7280;'>No scores recorded yet!</p>");
                }
                
            } catch (Exception e) {
                out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                e.printStackTrace();
            } // End of try-catch block
        %>

        <a href="index.jsp" class="btn-home">Exit to Home</a>
    </div>
</body>
</html>