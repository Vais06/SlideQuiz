<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Choose Mode</title>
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
            font-family: 'Inter', sans-serif; 
            background-color: var(--bg); 
            color: var(--text-main); 
            margin: 0; 
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            text-align: center;
            width: 100%;
            max-width: 700px;
            padding: 20px;
        }

        h2 { font-size: 2rem; margin-bottom: 0.5rem; color: var(--text-main); }
        .subtitle { color: var(--text-muted); margin-bottom: 3rem; }

        .mode-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }

        .mode-card {
            background: var(--card-bg);
            padding: 40px 30px;
            border-radius: 20px;
            border: 2px solid transparent;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            text-decoration: none;
            color: inherit;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .mode-card:hover {
            transform: translateY(-8px);
            border-color: var(--primary);
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
        }

        .icon-circle {
            width: 80px;
            height: 80px;
            background: #f3f4f6;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 2rem;
            margin-bottom: 20px;
            transition: background 0.3s;
        }

        .mode-card:hover .icon-circle {
            background: #eef2ff;
        }

        .mode-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .mode-desc {
            font-size: 0.9rem;
            color: var(--text-muted);
            line-height: 1.5;
        }

        .badge {
            margin-top: 15px;
            font-size: 0.75rem;
            font-weight: 600;
            color: var(--primary);
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Add Your Questions</h2>
    <p class="subtitle">Select how you want to populate your quiz content.</p>

    <div class="mode-grid">
        <a href="manualQuestions.jsp" class="mode-card">
            <div class="icon-circle">✍️</div>
            <div class="mode-title">Manual Entry</div>
            <div class="mode-desc">Create questions one by one. Best for custom trivia and specific formatting.</div>
            <div class="badge">Recommended</div>
        </a>

        <a href="uploadDoc.jsp" class="mode-card">
            <div class="icon-circle">📄</div>
            <div class="mode-title">Upload Document</div>
            <div class="mode-desc">Import questions directly from a PDF or DOC file using our AI parser.</div>
            <div class="badge" style="color: #6b7280;">Bulk Import</div>
        </a>
    </div>
</div>

</body>
</html>