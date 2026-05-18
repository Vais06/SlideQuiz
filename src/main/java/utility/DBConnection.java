package utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/quiz_app?useSSL=false&serverTimezone=UTC",
                "root",   // WAMP username
                ""        // WAMP password (usually empty)
            );
        } catch(Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
