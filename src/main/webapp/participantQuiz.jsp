<%@ page import="java.sql.*, utility.DBConnection" %>
<%
    Integer quizId = (Integer) session.getAttribute("active_quiz_id");
    if(quizId == null) { response.sendRedirect("index.jsp"); return; }

    // We will get the current question index from the database
    int currentQIndex = 0;
    String qText = "", opt1 = "", opt2 = "", opt3 = "", opt4 = "";
    
    try (Connection con = DBConnection.getConnection()) {
        // 1. Get current index from Quiz table
        PreparedStatement ps1 = con.prepareStatement("SELECT current_question_index FROM quizzes WHERE quizid = ?");
        ps1.setInt(1, quizId);
        ResultSet rs1 = ps1.executeQuery();
        if(rs1.next()) currentQIndex = rs1.getInt("current_question_index");

        // 2. Get the specific question details
        // We use OFFSET to get the Nth question for this quiz
        String sql = "SELECT * FROM questions WHERE quizid = ? LIMIT 1 OFFSET ?";
        PreparedStatement ps2 = con.prepareStatement(sql);
        ps2.setInt(1, quizId);
        ps2.setInt(2, currentQIndex - 1); // OFFSET is 0-based
        ResultSet rs2 = ps2.executeQuery();

        if(rs2.next()) {
            qText = rs2.getString("question_text");
            opt1 = rs2.getString("option1");
            opt2 = rs2.getString("option2");
            opt3 = rs2.getString("option3");
            opt4 = rs2.getString("option4");
        } else {
            response.sendRedirect("thankyou.jsp"); // Quiz finished
            return;
        }
    } catch(Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Live Quiz - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; padding: 20px; display: flex; justify-content: center; }
        .quiz-container { background: white; max-width: 600px; width: 100%; padding: 40px; border-radius: 20px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .q-header { color: #6b7280; font-weight: 600; text-transform: uppercase; letter-spacing: 1px; font-size: 0.8rem; }
        .question { font-size: 1.5rem; font-weight: 800; margin: 20px 0 30px 0; line-height: 1.4; }
        .options-grid { display: grid; grid-template-columns: 1fr; gap: 15px; }
        .option-btn { 
            background: white; border: 2px solid #e5e7eb; padding: 15px; border-radius: 12px; 
            text-align: left; font-size: 1.1rem; cursor: pointer; transition: all 0.2s; font-weight: 500;
        }
        .option-btn:hover { border-color: var(--primary); background: #f5f3ff; }
        .option-btn:active { transform: scale(0.98); }
    </style>
</head>
<body>
    <div class="quiz-container">
        <div class="q-header">Question <%= currentQIndex %></div>
        <div class="question"><%= qText %></div>

        <form action="SubmitAnswerServlet" method="post" class="options-grid">
            <input type="hidden" name="qIndex" value="<%= currentQIndex %>">
            <button type="submit" name="answer" value="1" class="option-btn">A. <%= opt1 %></button>
            <button type="submit" name="answer" value="2" class="option-btn">B. <%= opt2 %></button>
            <button type="submit" name="answer" value="3" class="option-btn">C. <%= opt3 %></button>
            <button type="submit" name="answer" value="4" class="option-btn">D. <%= opt4 %></button>
        </form>
    </div>

    <script>
        // Check every 2 seconds if the host has moved to the NEXT question
    // In participantQuiz.jsp
var initialQ = <%= currentQIndex %>; // If this is 1...
setInterval(function() {
    fetch('CheckStatusServlet')
        .then(res => res.text())
        .then(newIndex => {
            // ...and newIndex becomes 2, the page MUST reload
            if (newIndex.trim() !== "WAITING" && newIndex.trim() != initialQ) {
                window.location.reload();
            }
        });
}, 2000);
    </script>
</body>
</html>