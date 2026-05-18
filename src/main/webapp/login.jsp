<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f3f4f6; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); margin: 0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        
        .login-card {
            background: white;
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }
        .login-card h2 { margin: 0 0 10px 0; font-weight: 800; color: #111827; text-align: center; }
        .login-card p { text-align: center; color: #6b7280; margin-bottom: 30px; }

        label { display: block; font-weight: 600; margin-bottom: 5px; font-size: 0.9rem; }
        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 1rem;
        }
        input:focus { outline: none; border-color: var(--primary); ring: 2px var(--primary); }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
        }
        .footer-link { text-align: center; margin-top: 20px; font-size: 0.9rem; color: #6b7280; }
        .footer-link a { color: var(--primary); text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <div class="login-card">
        <h2>Welcome Back</h2>
        <p>Login to manage your quizzes</p>

        <form action="LoginServlet" method="post">
            <label>Email Address</label>
            <input type="email" name="email" placeholder="name@company.com" required>
            
            <label>Password</label>
            <input type="password" name="password" placeholder="••••••••" required>

            <button type="submit" class="btn-login">Sign In</button>
        </form>

        <div class="footer-link">
            Don't have an account? <a href="register1.jsp">Create one</a>
        </div>
    </div>
</body>
</html>