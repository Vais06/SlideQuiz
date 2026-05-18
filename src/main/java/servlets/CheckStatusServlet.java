package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CheckStatusServlet")
public class CheckStatusServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession(false);
        PrintWriter out = res.getWriter();

        // Use the active_quiz_id stored when they joined
        Object quizIdObj = (session != null) ? session.getAttribute("active_quiz_id") : null;

        if (quizIdObj == null) {
            out.print("WAITING");
            return;
        }

        int quizId = (int) quizIdObj;

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT status, current_question_index FROM quizzes WHERE quizid = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, quizId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String status = rs.getString("status");
                int index = rs.getInt("current_question_index");

                // If the host has started and moved to at least the first question
                if ("COMPLETED".equals(status)) {
                    out.print("FINISHED");
                } else if ("STARTED".equals(status)) {
                    out.print(index);
                } else {
                    out.print("WAITING");
                }
            }
        } catch (Exception e) {
            out.print("WAITING"); // Keep them waiting if DB is busy
        }
    }
}