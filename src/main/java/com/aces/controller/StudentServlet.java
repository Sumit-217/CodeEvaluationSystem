package com.aces.controller;

import com.aces.dao.QuestionDAO;
import com.aces.dao.SubmissionDAO;
import com.aces.dao.TestCaseDAO;
import com.aces.engine.CodeEvaluator;
import com.aces.model.Question;
import com.aces.model.Submission;
import com.aces.model.TestCase;
import com.aces.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/student")
public class StudentServlet extends HttpServlet {
    private QuestionDAO questionDAO;
    private TestCaseDAO testCaseDAO;
    private SubmissionDAO submissionDAO;

    @Override
    public void init() throws ServletException {
        questionDAO = new QuestionDAO();
        testCaseDAO = new TestCaseDAO();
        submissionDAO = new SubmissionDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isStudent(request)) {
            response.sendRedirect("index.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null)
            action = "dashboard";

        switch (action) {
            case "dashboard":
                showDashboard(request, response);
                break;
            case "solve":
                showSolvePage(request, response);
                break;
            case "history":
                showHistory(request, response);
                break;
            default:
                showDashboard(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isStudent(request)) {
            response.sendRedirect("index.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("submit_code".equals(action)) {
            submitCode(request, response);
        }
    }

    private boolean isStudent(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("user");
            return user != null && "student".equals(user.getRole());
        }
        return false;
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Question> questions = questionDAO.getAllQuestions();
        request.setAttribute("questions", questions);
        request.getRequestDispatcher("student_dashboard.jsp").forward(request, response);
    }

    private void showSolvePage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int questionId = Integer.parseInt(request.getParameter("id"));
        Question q = questionDAO.getQuestionById(questionId);
        request.setAttribute("question", q);
        request.getRequestDispatcher("solve_question.jsp").forward(request, response);
    }

    private void showHistory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        List<Submission> submissions = submissionDAO.getSubmissionsByUserId(user.getUserId());
        request.setAttribute("submissions", submissions);
        request.getRequestDispatcher("student_history.jsp").forward(request, response);
    }

    private void submitCode(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int questionId = Integer.parseInt(request.getParameter("question_id"));
        String sourceCode = request.getParameter("source_code");
        String language = request.getParameter("language");
        if (language == null || language.trim().isEmpty()) {
            language = "java";
        }

        Question q = questionDAO.getQuestionById(questionId);
        List<TestCase> testCases = testCaseDAO.getTestCasesByQuestionId(questionId);

        // Evaluate Code
        CodeEvaluator.EvaluationResult evalResult = CodeEvaluator.evaluateCode(sourceCode, language, testCases,
                q.getTotalMarks());

        // Save Submission
        User user = (User) request.getSession().getAttribute("user");
        Submission submission = new Submission();
        submission.setUserId(user.getUserId());
        submission.setQuestionId(questionId);
        submission.setSubmittedCode(sourceCode);
        submission.setScore(evalResult.getScore());
        submission.setStatus(evalResult.getStatus());
        submission.setLanguage(language);

        submissionDAO.saveSubmission(submission);

        // Set info for result page
        request.setAttribute("evalResult", evalResult);
        request.setAttribute("question", q);
        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}
