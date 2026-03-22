package com.aces.controller;

import com.aces.dao.QuestionDAO;
import com.aces.dao.SubmissionDAO;
import com.aces.dao.TestCaseDAO;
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

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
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
        if (!isAdmin(request)) {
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
            case "view_submissions":
                showSubmissions(request, response);
                break;
            case "delete_question":
                deleteQuestion(request, response);
                break;
            default:
                showDashboard(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("index.jsp");
            return;
        }

        String action = request.getParameter("action");

        switch (action) {
            case "add_question":
                addQuestion(request, response);
                break;
            case "add_testcase":
                addTestCase(request, response);
                break;
        }
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("user");
            return user != null && "admin".equals(user.getRole());
        }
        return false;
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Question> questions = questionDAO.getAllQuestions();
        request.setAttribute("questions", questions);
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }

    private void showSubmissions(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Submission> submissions = submissionDAO.getAllSubmissions();
        request.setAttribute("submissions", submissions);
        request.getRequestDispatcher("admin_submissions.jsp").forward(request, response);
    }

    private void addQuestion(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String inputFormat = request.getParameter("input_format");
        String outputFormat = request.getParameter("output_format");
        int totalMarks = Integer.parseInt(request.getParameter("total_marks"));

        Question q = new Question(0, title, description, inputFormat, outputFormat, totalMarks);
        int qId = questionDAO.addQuestion(q);

        // Redirect to add test case page for this new question
        response.sendRedirect("add_testcase.jsp?question_id=" + qId);
    }

    private void addTestCase(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int questionId = Integer.parseInt(request.getParameter("question_id"));
        String inputData = request.getParameter("input_data");
        String expectedOutput = request.getParameter("expected_output");

        TestCase tc = new TestCase(0, questionId, inputData, expectedOutput);
        testCaseDAO.addTestCase(tc);

        // Optionally allow adding more by sending back to the same page
        response.sendRedirect("add_testcase.jsp?question_id=" + questionId + "&success=1");
    }

    private void deleteQuestion(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        questionDAO.deleteQuestion(id);
        response.sendRedirect("admin?action=dashboard");
    }
}
