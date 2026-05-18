<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Create New Quiz</title>
    <style>
        :root { 
            --primary: #4f46e5; 
            --primary-hover: #4338ca;
            --bg: #f9fafb; 
            --card-bg: #ffffff;
            --text-main: #111827;
            --text-muted: #6b7280;
        }

        body { 
            font-family: 'Inter', -apple-system, sans-serif; 
            background-color: var(--bg); 
            color: var(--text-main); 
            margin: 0; 
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background: var(--card-bg);
            padding: 2.5rem;
            border-radius: 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 8px 10px -6px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 450px;
        }

        h2 { 
            color: var(--primary); 
            margin: 0 0 0.5rem 0; 
            font-size: 1.75rem;
            font-weight: 700;
        }

        p {
            color: var(--text-muted);
            margin-bottom: 2rem;
            font-size: 0.95rem;
        }

        .form-group { 
            margin-bottom: 1.5rem; 
        }

        label { 
            display: block; 
            margin-bottom: 0.5rem; 
            font-weight: 600; 
            font-size: 0.9rem; 
            color: #374151;
        }

        input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 1rem;
            transition: all 0.2s;
        }

        input:focus { 
            border-color: var(--primary); 
            outline: none; 
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        .btn {
            background: var(--primary);
            color: white;
            padding: 0.875rem 1.5rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 1rem;
            width: 100%;
            transition: background 0.2s, transform 0.1s;
            margin-top: 1rem;
        }

        .btn:hover { 
            background: var(--primary-hover); 
        }

        .btn:active {
            transform: scale(0.98);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 1.5rem;
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.9rem;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Step 1: Quiz Details</h2>
    <p>Set up the basic information for your new quiz.</p>

    <form action="CreateQuizServlet" method="post">
        <div class="form-group">
            <label for="title">Quiz Title</label>
            <input type="text" id="title" name="title" placeholder="e.g. Weekly Trivia" required>
        </div>

        <div class="form-group">
            <label for="num">Number of Questions</label>
            <input type="number" id="num" name="num" min="1" max="50" placeholder="e.g. 5" required>
        </div>

        <div class="form-group">
            <label for="time">Time per Question (seconds)</label>
            <input type="number" id="time" name="time" min="5" max="300" placeholder="e.g. 30" required>
        </div>

        <button type="submit" class="btn">Save & Continue →</button>
    </form>

    <a href="hostDashboard.jsp" class="back-link">← Back to Dashboard</a>
</div>

</body>
</html>