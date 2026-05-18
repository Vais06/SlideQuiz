package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LiveUpdateServlet")
public class LiveUpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String quizIdParam = req.getParameter("quizid");
        if (quizIdParam == null) {
            res.sendRedirect("hostDashboard.jsp");
            return;
        }

        int quizId = Integer.parseInt(quizIdParam);
        
        try (Connection con = DBConnection.getConnection()) {
            // 1. Get current progress and total questions
            String checkSql = "SELECT current_question_index, num_questions FROM quizzes WHERE quizid = ?";
            PreparedStatement psCheck = con.prepareStatement(checkSql);
            psCheck.setInt(1, quizId);
            ResultSet rs = psCheck.executeQuery();

            int currentIndex = 0;
            int totalQuestions = 0;

            if (rs.next()) {
                currentIndex = rs.getInt("current_question_index");
                totalQuestions = rs.getInt("num_questions");
            }

            // 2. Transition Logic:
            // If we are at the last question (currentIndex == totalQuestions) 
            // and host clicks 'Finish', set status to COMPLETED.
            if (currentIndex >= totalQuestions && totalQuestions > 0) {
                String endSql = "UPDATE quizzes SET status = 'COMPLETED' WHERE quizid = ?";
                PreparedStatement psEnd = con.prepareStatement(endSql);
                psEnd.setInt(1, quizId);
                psEnd.executeUpdate();
                
                // Redirect Host to the leaderboard
                res.sendRedirect("leaderboard.jsp?quizid=" + quizId);
            } else {
                // Otherwise, move to the next question
                String moveSql = "UPDATE quizzes SET current_question_index = current_question_index + 1, status = 'STARTED' WHERE quizid = ?";
                PreparedStatement psMove = con.prepareStatement(moveSql);
                psMove.setInt(1, quizId);
                psMove.executeUpdate();
                
                res.sendRedirect("hostLiveControl.jsp?quizid=" + quizId);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("hostDashboard.jsp?error=true");
        }
    }
}