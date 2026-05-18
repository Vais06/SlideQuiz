<%@ page import="java.sql.*, javax.servlet.http.*, utility.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Host Dashboard</title>
    <style>
        :root { --primary: #4f46e5; --success: #10b981; --bg: #f3f4f6; --text: #111827; }
        body { font-family: 'Inter', sans-serif; margin: 0; background: var(--bg); color: var(--text); display: flex; }
        .sidebar { width: 240px; background: white; height: 100vh; border-right: 1px solid #e5e7eb; padding: 20px; position: fixed; }
        .sidebar h3 { color: var(--primary); margin-bottom: 30px; }
        .sidebar a { display: block; padding: 12px; text-decoration: none; color: #4b5563; border-radius: 8px; margin-bottom: 8px; }
        .sidebar a:hover { background: #f9fafb; color: var(--primary); }
        .main { margin-left: 280px; padding: 40px; width: calc(100% - 280px); }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .create-btn { background: var(--primary); color: white; padding: 12px 24px; border-radius: 8px; text-decoration: none; font-weight: 600; display: inline-block; border: none; cursor: pointer; }
        .quiz-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 24px; }
        .quiz-card { background: white; padding: 24px; border-radius: 16px; border: 1px solid #e5e7eb; position: relative; }
        .tag { font-size: 12px; background: #eef2ff; color: var(--primary); padding: 4px 8px; border-radius: 4px; font-weight: bold; }
        .launch-btn { background: var(--success); color: white; width: 100%; margin-top: 15px; padding: 10px; border: none; border-radius: 8px; font-weight: 600; cursor: pointer; transition: opacity 0.2s; }
        .launch-btn:hover { opacity: 0.9; }
    </style>
</head>
<body>
    <div class="sidebar">
        <h3>Slido Clone</h3>
        <a href="hostDashboard.jsp">🏠 Dashboard</a>
        <a href="#">📊 Analytics</a>
        <a href="logout.jsp">🚪 Logout</a>
    </div>

    <div class="main">
        <div class="header">
            <h2>Your Quizzes</h2>
            <a class="create-btn" href="createQuizForm.jsp">+ Create New Quiz</a>
        </div>

        <div class="quiz-grid">
            <%
                try {
                    HttpSession sess = request.getSession(false);
                    if(sess == null || sess.getAttribute("userid") == null) {
                        response.sendRedirect("login.jsp");
                        return;
                    }
                    int hId = (int) sess.getAttribute("userid");
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM quizzes WHERE host_id=? ORDER BY quizid DESC");
                    ps.setInt(1, hId);
                    ResultSet rs = ps.executeQuery();
                    
                    while(rs.next()){
                        int qId = rs.getInt("quizid");
            %>
                <div class="quiz-card">
                    <span class="tag">CODE: #<%= qId %></span>
                    <h3 style="margin: 15px 0 5px 0;"><%= rs.getString("title") %></h3>
                    <p style="color: #6b7280; font-size: 14px; margin-bottom: 20px;">
                        Questions: <%= rs.getInt("num_questions") %> | Time: <%= rs.getInt("time_per_question") %>s
                    </p>
                    
                    <form action="StartQuizServlet" method="post">
                        <input type="hidden" name="quizid" value="<%= qId %>">
                        <button type="submit" class="launch-btn">Launch Quiz Live →</button>
                    </form>
                </div>
            <% 
                    } 
                } catch(Exception e) { 
                    out.println("Error: " + e.getMessage()); 
                } 
            %>
        </div>
    </div>
</body>
</html>