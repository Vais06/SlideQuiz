<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        
        .reg-card {
            background: white;
            width: 100%;
            max-width: 450px;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }
        .reg-card h2 { margin: 0 0 10px 0; font-weight: 800; color: #111827; text-align: center; }
        
        label { display: block; font-weight: 600; margin-bottom: 5px; font-size: 0.85rem; color: #374151; }
        input, select {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 1rem;
            background-color: white;
        }

        .btn-reg {
            width: 100%;
            padding: 14px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            margin-top: 10px;
        }
        .footer-link { text-align: center; margin-top: 20px; font-size: 0.9rem; color: #6b7280; }
        .footer-link a { color: var(--primary); text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <div class="reg-card">
        <h2>Create Account</h2>
        <p style="text-align: center; color: #6b7280; margin-bottom: 25px;">Join thousands of hosts today</p>

        <form action="RegisterServlet" method="post">
            <label>Full Name</label>
            <input type="text" name="name" placeholder="John Doe" required>

            <label>Email Address</label>
            <input type="email" name="email" placeholder="john@example.com" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Min. 8 characters" required>

            <label>I am a...</label>
            <select name="role" required>
                <option value="" disabled selected>Select your role</option>
                <option value="host">Host (Create Quizzes)</option>
                <option value="participant">Participant (Join Quizzes)</option>
            </select>

            <button type="submit" class="btn-reg">Create Account</button>
        </form>

        <div class="footer-link">
            Already have an account? <a href="login.jsp">Login here</a>
        </div>
    </div>
</body>
</html>