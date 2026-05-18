package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CreateQuizServlet")
public class CreateQuizServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("userid") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String title = req.getParameter("title");
        int num = Integer.parseInt(req.getParameter("num"));
        int time = Integer.parseInt(req.getParameter("time"));
        int hostId = (int) session.getAttribute("userid");

        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO quizzes(title, host_id, num_questions, time_per_question) VALUES(?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, title);
            ps.setInt(2, hostId);
            ps.setInt(3, num);
            ps.setInt(4, time);
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                session.setAttribute("quizid", rs.getInt(1));
                session.setAttribute("total_qs", num);
                session.setAttribute("current_q_no", 1); // Start at question 1
                res.sendRedirect("choosemode.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}