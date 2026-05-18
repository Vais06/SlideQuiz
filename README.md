# SlideQuiz 🎯

A real-time live quiz platform built with Java, JSP, and MySQL — similar to Slido/Kahoot.
Hosts can create and launch quizzes live, while participants join and answer in real-time.

## Features
- Host dashboard to create, manage, and launch quizzes
- Participants join via Quiz ID — no account needed to play
- Real-time question progression using server polling
- Live leaderboard with scores after each quiz
- Role-based login (Host / Participant)
- Manual question entry with 4 options and correct answer selection

## Tech Stack
- **Backend:** Java, JSP, Servlets
- **Frontend:** HTML, CSS (Vanilla)
- **Database:** MySQL
- **Server:** Apache Tomcat

## Project Structure
src/
├── servlets/
│   ├── LoginServlet.java
│   ├── RegisterServlet.java
│   ├── CreateQuizServlet.java
│   ├── StartQuizServlet.java
│   ├── LiveUpdateServlet.java
│   ├── JoinQuizServlet.java
│   ├── SubmitAnswerServlet.java
│   ├── CheckStatusServlet.java
│   └── AddQuestionServlet.java
├── utility/
│   └── DBConnection.java
WebContent/
├── index.jsp
├── login.jsp
├── register.jsp
├── hostDashboard.jsp
├── participantQuiz.jsp
├── leaderboard.jsp
└── ...
## How to Run
1. Clone this repository
2. Import into Eclipse as a Dynamic Web Project
3. Set up MySQL and create a database called `quiz_app`
4. Run the following SQL to create tables:

```sql
CREATE TABLE users (
  userid INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100),
  email VARCHAR(100),
  password VARCHAR(100),
  role VARCHAR(20)
);

CREATE TABLE quizzes (
  quizid INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200),
  host_id INT,
  num_questions INT,
  time_per_question INT,
  status VARCHAR(20) DEFAULT 'WAITING',
  current_question_index INT DEFAULT 0
);

CREATE TABLE questions (
  questionid INT AUTO_INCREMENT PRIMARY KEY,
  quizid INT,
  question_text TEXT,
  option1 VARCHAR(200),
  option2 VARCHAR(200),
  option3 VARCHAR(200),
  option4 VARCHAR(200),
  correct_option INT
);

CREATE TABLE answers (
  answerid INT AUTO_INCREMENT PRIMARY KEY,
  quizid INT,
  questionid INT,
  userid INT,
  selected_option INT,
  is_correct BOOLEAN
);
```

5. Update DB credentials in `src/utility/DBConnection.java` if needed
6. Deploy on Apache Tomcat
7. Open `http://localhost:8080/SlideQuiz`

## How It Works
1. Host registers and logs in
2. Host creates a quiz with title, number of questions and time per question
3. Host adds questions manually with 4 options
4. Host launches quiz — participants join using the Quiz ID
5. Host controls question progression from the Live Control Panel
6. Participants answer in real-time
7. Leaderboard shows final scores after quiz ends

## Author
Built by [Vaishnavi Chavan] — BSc CS Graduate  
📧 [chavanvaishu06@gmail.com]  
