package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubmitAnswerServlet")
public class SubmitAnswerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("active_quiz_id") == null) {
            res.sendRedirect("index.jsp");
            return;
        }

        int quizId = (int) session.getAttribute("active_quiz_id");
        int userId = (int) session.getAttribute("userid"); 
        int qIndex = Integer.parseInt(req.getParameter("qIndex"));
        int selectedOpt = Integer.parseInt(req.getParameter("answer"));

        try (Connection con = DBConnection.getConnection()) {
            // 1. Identify the Question ID and Correct Option
            // We fetch the actual 'questionid' based on the current index the host is on
            String findQ = "SELECT questionid, correct_option FROM questions WHERE quizid = ? LIMIT 1 OFFSET ?";
            PreparedStatement ps1 = con.prepareStatement(findQ);
            ps1.setInt(1, quizId);
            ps1.setInt(2, qIndex - 1);
            ResultSet rs = ps1.executeQuery();

            int actualQuestionId = 0;
            boolean isCorrect = false;

            if (rs.next()) {
                actualQuestionId = rs.getInt("questionid");
                if (selectedOpt == rs.getInt("correct_option")) {
                    isCorrect = true;
                }
            }

            // 2. Insert into your existing 'answers' table
            String saveSql = "INSERT INTO answers (quizid, questionid, userid, selected_option, is_correct) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps2 = con.prepareStatement(saveSql);
            ps2.setInt(1, quizId);
            ps2.setInt(2, actualQuestionId);
            ps2.setInt(3, userId);
            ps2.setInt(4, selectedOpt);
            ps2.setBoolean(5, isCorrect);
            ps2.executeUpdate();

            // 3. Redirect to wait for the host to move to the next question
            res.sendRedirect("waitingForNext.jsp?qIndex=" + qIndex);

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("participantQuiz.jsp?error=true");
        }
    }
}