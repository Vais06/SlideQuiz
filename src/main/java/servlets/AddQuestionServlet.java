package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddQuestionServlet")
public class AddQuestionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("quizid") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        try {
            int qId = (int) session.getAttribute("quizid");
            int current = (int) session.getAttribute("current_q_no");
            int total = (int) session.getAttribute("total_qs");

            // Capture form data
            String qText = req.getParameter("questionText");
            String o1 = req.getParameter("opt1");
            String o2 = req.getParameter("opt2");
            String o3 = req.getParameter("opt3");
            String o4 = req.getParameter("opt4");
            String correct = req.getParameter("correctOpt");

            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO questions(quizid, question_text, option1, option2, option3, option4, correct_option) VALUES(?,?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, qId);
            ps.setString(2, qText);
            ps.setString(3, o1);
            ps.setString(4, o2);
            ps.setString(5, o3);
            ps.setString(6, o4);
            ps.setString(7, correct);
            ps.executeUpdate();

            if (current < total) {
                session.setAttribute("current_q_no", current + 1);
                res.sendRedirect("manualQuestions.jsp");
            } else {
                session.removeAttribute("current_q_no");
                res.sendRedirect("hostDashboard.jsp?success=true");
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("System Error: " + e.getMessage());
        }
    }
}