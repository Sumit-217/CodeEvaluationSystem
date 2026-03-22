package com.aces.model;

public class TestCase {
    private int testcaseId;
    private int questionId;
    private String inputData;
    private String expectedOutput;

    public TestCase() {
    }

    public TestCase(int testcaseId, int questionId, String inputData, String expectedOutput) {
        this.testcaseId = testcaseId;
        this.questionId = questionId;
        this.inputData = inputData;
        this.expectedOutput = expectedOutput;
    }

    public int getTestcaseId() {
        return testcaseId;
    }

    public void setTestcaseId(int testcaseId) {
        this.testcaseId = testcaseId;
    }

    public int getQuestionId() {
        return questionId;
    }

    public void setQuestionId(int questionId) {
        this.questionId = questionId;
    }

    public String getInputData() {
        return inputData;
    }

    public void setInputData(String inputData) {
        this.inputData = inputData;
    }

    public String getExpectedOutput() {
        return expectedOutput;
    }

    public void setExpectedOutput(String expectedOutput) {
        this.expectedOutput = expectedOutput;
    }
}
