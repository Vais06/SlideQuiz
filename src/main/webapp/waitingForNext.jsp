<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Waiting for Host - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f9fafb; }
        body { 
            font-family: 'Inter', sans-serif; 
            background: var(--bg); 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            min-height: 100vh; 
            margin: 0; 
        }
        .card { 
            background: white; 
            padding: 50px; 
            border-radius: 24px; 
            box-shadow: 0 10px 25px rgba(0,0,0,0.05); 
            text-align: center; 
            max-width: 400px;
        }
        .success-icon {
            font-size: 3rem;
            color: #10b981;
            margin-bottom: 20px;
        }
        .loader-bar {
            width: 100%;
            height: 4px;
            background: #e5e7eb;
            border-radius: 2px;
            margin: 25px 0;
            overflow: hidden;
        }
        .loader-progress {
            width: 40%;
            height: 100%;
            background: var(--primary);
            animation: move 1.5s infinite ease-in-out;
        }
        @keyframes move {
            0% { transform: translateX(-100%); }
            100% { transform: translateX(250%); }
        }
    </style>
</head>
<body>
    <div class="card">
        <div class="success-icon">✓</div>
        <h2>Answer Submitted!</h2>
        <p style="color: #6b7280;">Waiting for the host to move to the next question.</p>
        
        <div class="loader-bar">
            <div class="loader-progress"></div>
        </div>
    </div>

    <script>
        // Get the question index we just finished from the URL
        const urlParams = new URLSearchParams(window.location.search);
        const finishedQ = urlParams.get('qIndex');

        // Poll the server to see if the host changed the question index
        setInterval(function() {
    fetch('CheckStatusServlet')
        .then(res => res.text())
        .then(currentIndex => {
            if (currentIndex === "FINISHED") {
                window.location.href = "thankyou.jsp";
            } else if (currentIndex !== "WAITING" && currentIndex != finishedQ) {
                window.location.href = "participantQuiz.jsp";
            }
        });
}, 2000);
    </script>
</body>
</html>