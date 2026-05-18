package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StartQuizServlet")
public class StartQuizServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int quizId = Integer.parseInt(req.getParameter("quizid"));

        try (Connection con = DBConnection.getConnection()) {
            // Update status to 'STARTED' so participants' polling catches it
        	String sql = "UPDATE quizzes SET status = 'STARTED', current_question_index = 1 WHERE quizid = ?";
        	PreparedStatement ps = con.prepareStatement(sql);
        	ps.setInt(1, quizId);
        	ps.executeUpdate();
        	
            // Redirect host to the Live Control Panel
            res.sendRedirect("hostLiveControl.jsp?quizid=" + quizId);
        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("hostDashboard.jsp?error=failed_to_start");
        }
    }
}