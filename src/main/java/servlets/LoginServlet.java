package servlets;

import utility.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // Create session
                HttpSession session = request.getSession();
                session.setAttribute("userid", rs.getInt("userid"));
                session.setAttribute("username", rs.getString("username"));
                session.setAttribute("role", rs.getString("role"));

                // Role-based navigation
                String role = rs.getString("role");

                if (role != null && role.equalsIgnoreCase("host")) {
                    response.sendRedirect("hostDashboard.jsp");
                } else if (role != null && role.equalsIgnoreCase("participant")) {
                    response.sendRedirect("participantDashboard.jsp");
                } else {
                    // fallback if role is incorrect
                    response.sendRedirect("login.jsp");
                }

            } else {
                response.getWriter().println("Invalid email or password");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Something went wrong. Please try again.");
        }
    }
}
