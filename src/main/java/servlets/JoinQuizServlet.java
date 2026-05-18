package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/JoinQuizServlet")
public class JoinQuizServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String quizCodeStr = req.getParameter("quizCode");
        HttpSession session = req.getSession();

        if (quizCodeStr == null || quizCodeStr.isEmpty()) {
            res.sendRedirect("index.jsp?error=invalid_code");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            // We search for the quiz by its ID (which acts as the join code)
            String sql = "SELECT * FROM quizzes WHERE quizid = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(quizCodeStr));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Quiz exists! Store quiz info in participant's session
                session.setAttribute("active_quiz_id", rs.getInt("quizid"));
                session.setAttribute("quiz_title", rs.getString("title"));
                
                // Redirect to waiting lobby
                res.sendRedirect("waitingLobby.jsp");
            } else {
                res.sendRedirect("index.jsp?error=not_found");
            }
        } catch (Exception e) {
            res.setContentType("text/html");
            e.printStackTrace(res.getWriter()); 
        }
    }
}