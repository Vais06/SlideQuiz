<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Integer current = (Integer) session.getAttribute("current_q_no");
    Integer total = (Integer) session.getAttribute("total_qs");
    if(current == null) { response.sendRedirect("hostDashboard.jsp"); return; }
    double progress = ((double)(current - 1) / total) * 100;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Questions</title>
    <style>
        body { font-family: 'Inter', sans-serif; background: #f9fafb; display: flex; justify-content: center; padding-top: 50px; }
        .card { background: white; padding: 32px; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); width: 100%; max-width: 550px; }
        .progress-container { height: 8px; background: #e5e7eb; border-radius: 10px; margin: 20px 0; overflow: hidden; }
        .progress-bar { height: 100%; background: #4f46e5; width: <%= progress %>%; transition: width 0.4s; }
        .input-group { margin-bottom: 16px; }
        label { display: block; font-weight: 600; margin-bottom: 6px; font-size: 14px; color: #374151; }
        input, textarea, select { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 8px; box-sizing: border-box; }
        .btn-submit { background: #4f46e5; color: white; border: none; padding: 14px; width: 100%; border-radius: 8px; font-weight: 600; cursor: pointer; margin-top: 10px; }
        .option-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
    </style>
</head>
<body>
    <div class="card">
        <h2 style="margin:0;">Step 3: Add Question Details</h2>
        <p style="color:#6b7280;">Question <%= current %> of <%= total %></p>
        
        <div class="progress-container"><div class="progress-bar"></div></div>

        <form action="AddQuestionServlet" method="post">
            <div class="input-group">
                <label>Question Text</label>
                <textarea name="questionText" rows="3" placeholder="What is the purpose of..." required></textarea>
            </div>

            <div class="option-grid">
                <div class="input-group"><label>Option 1</label><input type="text" name="opt1" required></div>
                <div class="input-group"><label>Option 2</label><input type="text" name="opt2" required></div>
                <div class="input-group"><label>Option 3</label><input type="text" name="opt3" required></div>
                <div class="input-group"><label>Option 4</label><input type="text" name="opt4" required></div>
            </div>

            <div class="input-group">
                <label>Correct Option Number</label>
                <select name="correctOpt">
                    <option value="1">Option 1</option>
                    <option value="2">Option 2</option>
                    <option value="3">Option 3</option>
                    <option value="4">Option 4</option>
                </select>
            </div>

            <button type="submit" class="btn-submit">
                <%= (current < total) ? "Save & Next Question" : "Complete Quiz Setup" %>
            </button>
        </form>
    </div>
</body>
</html>