<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.aces.model.Question" %>
<%@ page import="com.aces.model.User" %>
<% 
    User user = (User) session.getAttribute("user"); 
    if (user == null || !"student".equals(user.getRole())) {
        response.sendRedirect("index.jsp"); 
        return; 
    } 
    Question q = (Question) request.getAttribute("question"); 
    if (q == null) { 
        response.sendRedirect("student?action=dashboard"); 
        return; 
    } 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Solve: <%= q.getTitle() %> - ACES</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .split-layout {
            display: grid;
            grid-template-columns: 1fr 1.5fr;
            gap: 2rem;
            align-items: start;
        }
        @media (max-width: 1024px) {
            .split-layout { grid-template-columns: 1fr; }
        }
        .problem-desc-card {
            position: sticky;
            top: 100px;
            max-height: calc(100vh - 150px);
            overflow-y: auto;
            padding: 2.5rem;
        }
        .editor-container {
            position: relative;
        }
    </style>
    <script src="js/theme.js"></script>
</head>
<body>
    <nav class="navbar">
        <a href="student?action=dashboard" class="navbar-brand">ACES DASHBOARD</a>
        <div class="navbar-nav">
            <a href="student?action=dashboard">Challenges</a>
            <a href="student?action=history">My Submissions</a>
            <a href="auth?action=logout" class="btn btn-danger" style="padding: 0.5rem 1rem; margin-left: 1rem;">Logout</a>
        </div>
    </nav>

    <div class="container fade-in" style="max-width: 1500px;">
        <div class="split-layout">
            <div class="card problem-desc-card">
                <div style="display: flex; justify-content: space-between; align-items: start; margin-bottom: 2rem;">
                    <h1 style="margin-bottom: 0;"><%= q.getTitle() %></h1>
                    <span class="badge badge-success" style="font-size: 0.9rem; padding: 0.5rem 1rem;"><%= q.getTotalMarks() %> Marks</span>
                </div>

                <div style="margin-bottom: 2rem;">
                    <h3 style="font-size: 1.1rem; text-transform: uppercase; color: var(--text-muted); letter-spacing: 0.05em; margin-bottom: 1rem;">Description</h3>
                    <p style="white-space: pre-wrap; line-height: 1.7;"><%= q.getDescription() %></p>
                </div>

                <div style="margin-bottom: 2rem;">
                    <h3 style="font-size: 1.1rem; text-transform: uppercase; color: var(--text-muted); letter-spacing: 0.05em; margin-bottom: 1rem;">Input Format</h3>
                    <p style="white-space: pre-wrap; line-height: 1.7; background: #f8fafc; padding: 1rem; border-radius: 8px; border-left: 4px solid var(--primary);"><%= q.getInputFormat() %></p>
                </div>

                <div>
                    <h3 style="font-size: 1.1rem; text-transform: uppercase; color: var(--text-muted); letter-spacing: 0.05em; margin-bottom: 1rem;">Output Format</h3>
                    <p style="white-space: pre-wrap; line-height: 1.7; background: #f8fafc; padding: 1rem; border-radius: 8px; border-left: 4px solid var(--success);"><%= q.getOutputFormat() %></p>
                </div>
            </div>

            <div class="editor-container">
                <div class="card" style="padding: 2rem;">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
                        <h3 style="margin-bottom: 0;">Code Solution</h3>
                        <div style="display: flex; gap: 1rem; align-items: center;">
                            <label for="langSelect" style="font-weight: 500; color: var(--text-muted); margin: 0;">Language:</label>
                            <select name="language" id="langSelect" form="submissionForm" style="padding: 0.3rem 0.5rem; font-weight: bold; border-radius: 4px; border: 1px solid #ccc;">
                                <option value="java" selected>Java 11+</option>
                                <option value="python">Python 3</option>
                                <option value="c">C (GCC)</option>
                                <option value="cpp">C++ (G++)</option>
                            </select>
                        </div>
                    </div>

                    <form action="student" method="POST" id="submissionForm">
                        <input type="hidden" name="action" value="submit_code">
                        <input type="hidden" name="question_id" value="<%= q.getQuestionId() %>">
                        <div id="languageHint" style="font-size: 0.85rem; color: var(--text-muted); margin-bottom: 1rem;">Main class must be <strong>Solution</strong></div>

                        <div style="border-radius: 8px; overflow: hidden; border: 1px solid #1e293b;">
                            <textarea name="source_code" id="sourceCodeEditor" class="form-control code-editor" spellcheck="false" 
                                style="min-height: 500px; width: 100%; border: none; font-family: monospace; padding: 1rem;" required>import java.util.*;

public class Solution {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        // Write your logic here
        
    }
}</textarea>
                        </div>

                        <div style="margin-top: 2rem; display: flex; justify-content: flex-end; align-items: center; gap: 1.5rem;">
                            <span class="text-muted" style="font-size: 0.9rem;">Ready to submit?</span>
                            <button type="submit" class="btn btn-success" style="padding: 1rem 2.5rem; font-size: 1.1rem;">Submit Solution</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <script>
        const langSelect = document.getElementById('langSelect');
        const editor = document.getElementById('sourceCodeEditor');
        const hint = document.getElementById('languageHint');

        const boilerplates = {
            java: `import java.util.*;\n\npublic class Solution {\n    public static void main(String[] args) {\n        Scanner scanner = new Scanner(System.in);\n        // Write your logic here\n        \n    }\n}`,
            python: `# Write your logic here\nimport sys\n\n# Read input from stdin if needed\n# input_data = sys.stdin.read()\n`,
            c: `#include <stdio.h>\n#include <stdlib.h>\n\nint main() {\n    // Write your C logic here\n    \n    return 0;\n}`,
            cpp: `#include <iostream>\nusing namespace std;\n\nint main() {\n    // Write your C++ logic here\n    \n    return 0;\n}`
        };

        const hints = {
            java: 'Main class must be <strong>Solution</strong>',
            python: 'Execution via standard python interpreter.',
            c: 'Compiled using GCC. Keep main() intact.',
            cpp: 'Compiled using G++. Keep main() intact.'
        };

        langSelect.addEventListener('change', function() {
            const lang = this.value;
            editor.value = boilerplates[lang];
            hint.innerHTML = hints[lang];
        });
    </script>
</body>
</html>