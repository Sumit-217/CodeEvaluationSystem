package com.aces.dao;

import com.aces.model.TestCase;
import com.aces.util.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class TestCaseDAO {

    public boolean addTestCase(TestCase tc) {
        String query = "INSERT INTO TestCases (question_id, input_data, expected_output) VALUES (?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, tc.getQuestionId());
            stmt.setString(2, tc.getInputData());
            stmt.setString(3, tc.getExpectedOutput());

            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<TestCase> getTestCasesByQuestionId(int questionId) {
        List<TestCase> list = new ArrayList<>();
        String query = "SELECT * FROM TestCases WHERE question_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, questionId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                list.add(new TestCase(
                        rs.getInt("testcase_id"),
                        rs.getInt("question_id"),
                        rs.getString("input_data"),
                        rs.getString("expected_output")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean deleteTestCase(int id) {
        String query = "DELETE FROM TestCases WHERE testcase_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
