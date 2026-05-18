<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>SlideQuiz - Join the Conversation</title>
    <style>
        :root { --primary: #4f46e5; --primary-hover: #4338ca; --bg: #f9fafb; --text: #111827; }
        body { margin: 0; font-family: 'Inter', sans-serif; background-color: var(--bg); color: var(--text); }
        
        .navbar {
            background-color: white;
            padding: 15px 10%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #e5e7eb;
        }
        .navbar h2 { color: var(--primary); margin: 0; font-weight: 800; }
        .nav-buttons a { text-decoration: none; margin-left: 10px; }
        .btn-outline { border: 2px solid var(--primary); color: var(--primary); background: transparent; padding: 8px 20px; border-radius: 8px; font-weight: 600; cursor: pointer; }
        .btn-solid { background: var(--primary); color: white; border: none; padding: 10px 22px; border-radius: 8px; font-weight: 600; cursor: pointer; }

        .hero {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 70vh;
            text-align: center;
            padding: 0 20px;
        }
        .hero h1 { font-size: 3rem; margin-bottom: 10px; font-weight: 800; }
        .hero p { color: #6b7280; font-size: 1.2rem; margin-bottom: 30px; }

        .join-card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 450px;
        }
        .join-card input {
            width: 100%;
            padding: 15px;
            font-size: 1.1rem;
            border-radius: 10px;
            border: 2px solid #e5e7eb;
            box-sizing: border-box;
            margin-bottom: 15px;
            text-align: center;
        }
        .join-card input:focus { outline: none; border-color: var(--primary); }
        .join-btn {
            width: 100%;
            padding: 15px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }
        .join-btn:hover { background: var(--primary-hover); }
    </style>
</head>
<body>
    <div class="navbar">
        <h2>SlideQuiz</h2>
        <div class="nav-buttons">
            <a href="login.jsp"><button class="btn-outline">Login</button></a>
            <a href="register1.jsp"><button class="btn-solid">Sign Up Free</button></a>
        </div>
    </div>

    <div class="hero">
        <h1>The ultimate quiz platform</h1>
        <p>Engage your audience in real-time with live polls and quizzes.</p>
        
        <div class="join-card">
            <form action="JoinQuizServlet" method="post">
                <input type="text" name="quizCode" placeholder="Enter Quiz ID (e.g. 101)" required>
                <button type="submit" class="join-btn">Join Quiz →</button>
            </form>
        </div>
    </div>
</body>
</html>