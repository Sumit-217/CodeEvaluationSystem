package com.aces.engine;

import com.aces.model.TestCase;
import java.io.*;
import java.nio.file.Files;
import java.util.List;
import java.util.concurrent.TimeUnit;

public class CodeEvaluator {

    private static final long TIMEOUT_SECONDS = 3;

    public static EvaluationResult evaluateCode(String sourceCode, String language, List<TestCase> testCases, int totalMarks) {
        EvaluationResult result = new EvaluationResult();
        File tempDir = new File(
                System.getProperty("java.io.tmpdir") + File.separator + "code_eval_" + System.currentTimeMillis());

        try {
            if (!tempDir.exists() && !tempDir.mkdir()) {
                result.setStatus("System Error: Could not create temp directory");
                return result;
            }

            File sourceFile;
            ProcessBuilder compilePb = null;
            String[] executionCommand;

            String lang = language.toLowerCase();
            
            // 1. Detect Java Class Name dynamically
            String fileName = "Solution";
            if (lang.equals("java")) {
                java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("public\\s+class\\s+([A-Za-z0-9_$]+)").matcher(sourceCode);
                if (matcher.find()) {
                    fileName = matcher.group(1);
                }
            }

            switch (lang) {
                case "python":
                    sourceFile = new File(tempDir, "solution.py");
                    executionCommand = new String[] { "python", "solution.py" };
                    break;
                case "c":
                    sourceFile = new File(tempDir, "solution.c");
                    compilePb = new ProcessBuilder("gcc", "solution.c", "-o", "solution");
                    executionCommand = new String[] { System.getProperty("os.name").toLowerCase().contains("win") ? "solution.exe" : "./solution" };
                    break;
                case "cpp":
                    sourceFile = new File(tempDir, "solution.cpp");
                    compilePb = new ProcessBuilder("g++", "solution.cpp", "-o", "solution");
                    executionCommand = new String[] { System.getProperty("os.name").toLowerCase().contains("win") ? "solution.exe" : "./solution" };
                    break;
                case "java":
                default:
                    sourceFile = new File(tempDir, fileName + ".java");
                    compilePb = new ProcessBuilder("javac", fileName + ".java");
                    executionCommand = new String[] { "java", fileName };
                    break;
            }

            try (PrintWriter out = new PrintWriter(sourceFile)) {
                out.println(sourceCode);
            }

            if (compilePb != null) {
                compilePb.directory(tempDir);
                compilePb.redirectErrorStream(true); // Merge streams to prevent deadlock
                Process compileProcess = compilePb.start();
                
                // Read output while the process runs to clear the buffer
                String compileOutput = readStream(compileProcess.getInputStream()); 
                boolean finished = compileProcess.waitFor(TIMEOUT_SECONDS, TimeUnit.SECONDS);

                if (!finished) {
                    compileProcess.destroyForcibly();
                    result.setStatus("Compilation Error: Timeout");
                    return result;
                }

                if (compileProcess.exitValue() != 0) {
                    result.setStatus("Compilation Error");
                    result.setFeedback(compileOutput);
                    return result;
                }
            }

            // Execute test cases
            int passedTests = 0;
            for (TestCase tc : testCases) {
                ProcessBuilder runPb = new ProcessBuilder(executionCommand);
                runPb.directory(tempDir);
                runPb.redirectErrorStream(true); // Merge error and input streams
                Process runProcess = runPb.start();

                // Pass input
                try (OutputStream os = runProcess.getOutputStream();
                        PrintWriter pw = new PrintWriter(os)) {
                    pw.print(tc.getInputData());
                    pw.flush();
                }

                // Immediate stream consumption
                String runOutput = readStream(runProcess.getInputStream());

                boolean executed = runProcess.waitFor(TIMEOUT_SECONDS, TimeUnit.SECONDS);

                if (!executed) {
                    runProcess.destroyForcibly();
                    result.setStatus("Runtime Error: Exceeded time limit on Test Case " + tc.getTestcaseId());
                    return result;
                }

                if (runProcess.exitValue() != 0) {
                    result.setStatus("Runtime Error on Test Case " + tc.getTestcaseId());
                    result.setFeedback(runOutput.trim());
                    return result;
                }

                String actualOutput = runOutput.trim();
                String expectedOutput = tc.getExpectedOutput().trim();

                if (actualOutput.equals(expectedOutput)) {
                    passedTests++;
                } else {
                    if (result.getStatus() == null) {
                        result.setStatus("Failed Test Case " + tc.getTestcaseId());
                        result.setFeedback("Expected: " + expectedOutput + "\nActual: " + actualOutput);
                    }
                }
            }

            double score = testCases.isEmpty() ? 0 : ((double) passedTests / testCases.size()) * totalMarks;
            result.setScore(score);
            result.setPassedCount(passedTests);

            if (passedTests == testCases.size() && !testCases.isEmpty()) {
                result.setStatus("Passed All Test Cases");
            } else if (result.getStatus() == null) {
                result.setStatus("Failed Some Test Cases");
            }

            return result;

        } catch (Exception e) {
            e.printStackTrace();
            result.setStatus("System Error: " + e.getMessage());
            return result;
        } finally {
            cleanupTempDirectory(tempDir);
        }
    }

    private static String readStream(InputStream is) throws IOException {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = new BufferedReader(new InputStreamReader(is))) {
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line).append("\n");
            }
        }
        return sb.toString();
    }

    private static void cleanupTempDirectory(File tempDir) {
        if (tempDir.exists() && tempDir.isDirectory()) {
            File[] files = tempDir.listFiles();
            if (files != null) {
                for (File f : files) {
                    f.delete();
                }
            }
            tempDir.delete();
        }
    }

    // Inner class holding evaluation result
    public static class EvaluationResult {
        private String status;
        private String feedback;
        private double score;
        private int passedCount;

        // Getters and Setters
        public String getStatus() {
            return status;
        }

        public void setStatus(String status) {
            this.status = status;
        }

        public String getFeedback() {
            return feedback;
        }

        public void setFeedback(String feedback) {
            this.feedback = feedback;
        }

        public double getScore() {
            return score;
        }

        public void setScore(double score) {
            this.score = score;
        }

        public int getPassedCount() {
            return passedCount;
        }

        public void setPassedCount(int passedCount) {
            this.passedCount = passedCount;
        }
    }
}
