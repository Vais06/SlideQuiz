<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Waiting Lobby - SlideQuiz</title>
    <style>
        :root { --primary: #4f46e5; --bg: #f9fafb; }
        body { font-family: 'Inter', sans-serif; background: var(--bg); display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .lobby-card { background: white; padding: 50px; border-radius: 20px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); text-align: center; max-width: 400px; width: 100%; }
        .loader { border: 4px solid #f3f3f3; border-top: 4px solid var(--primary); border-radius: 50%; width: 40px; height: 40px; animation: spin 1s linear infinite; margin: 20px auto; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        h2 { color: var(--primary); margin-bottom: 10px; }
        p { color: #6b7280; }
    </style>
</head>
<body>
    <div class="lobby-card">
        <div class="loader"></div>
        <h2>Joined: <%= session.getAttribute("quiz_title") %></h2>
        <p>Waiting for the host to start the quiz...</p>
        <p style="font-size: 0.8rem;">You are in the lobby for Quiz ID: #<%= session.getAttribute("active_quiz_id") %></p>
    </div>

    <script>
        // Simple polling to check if quiz has started
        
    setInterval(function() {
        fetch('CheckStatusServlet')
            .then(response => response.text())
            .then(data => {
                data = data.trim(); // Remove any hidden spaces
                console.log("Server response:", data);
                
                // If the response is a number (like "1", "2", "3") 
                // it means the quiz is LIVE.
                if (data !== "WAITING" && data !== "ERROR" && data !== "") {
                    window.location.href = "participantQuiz.jsp";
                }
            })
            .catch(err => console.error("Polling error:", err));
    }, 2000);
</script>
  
</body>
</html>