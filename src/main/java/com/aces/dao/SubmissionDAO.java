package com.aces.dao;

import com.aces.model.Submission;
import com.aces.util.DatabaseConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class SubmissionDAO {

    public void saveSubmission(Submission s) {
        String query = "INSERT INTO Submissions (user_id, question_id, submitted_code, score, status, language) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, s.getUserId());
            stmt.setInt(2, s.getQuestionId());
            stmt.setString(3, s.getSubmittedCode());
            stmt.setDouble(4, s.getScore());
            stmt.setString(5, s.getStatus());
            stmt.setString(6, s.getLanguage());

            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Submission> getSubmissionsByUserId(int userId) {
        List<Submission> list = new ArrayList<>();
        String query = "SELECT s.*, q.title as question_title FROM Submissions s " +
                "JOIN Questions q ON s.question_id = q.question_id " +
                "WHERE s.user_id = ? ORDER BY s.submission_time DESC";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Submission sub = new Submission();
                sub.setSubmissionId(rs.getInt("submission_id"));
                sub.setUserId(rs.getInt("user_id"));
                sub.setQuestionId(rs.getInt("question_id"));
                sub.setSubmittedCode(rs.getString("submitted_code"));
                sub.setScore(rs.getDouble("score"));
                sub.setStatus(rs.getString("status"));
                sub.setLanguage(rs.getString("language"));
                sub.setSubmissionTime(rs.getTimestamp("submission_time"));
                sub.setQuestionTitle(rs.getString("question_title"));

                list.add(sub);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Submission> getAllSubmissions() {
        List<Submission> list = new ArrayList<>();
        String query = "SELECT s.*, q.title as question_title, u.name as student_name " +
                "FROM Submissions s " +
                "JOIN Questions q ON s.question_id = q.question_id " +
                "JOIN Users u ON s.user_id = u.user_id " +
                "ORDER BY s.submission_time DESC";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query);
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Submission sub = new Submission();
                sub.setSubmissionId(rs.getInt("submission_id"));
                sub.setUserId(rs.getInt("user_id"));
                sub.setQuestionId(rs.getInt("question_id"));
                sub.setSubmittedCode(rs.getString("submitted_code"));
                sub.setScore(rs.getDouble("score"));
                sub.setStatus(rs.getString("status"));
                sub.setLanguage(rs.getString("language"));
                sub.setSubmissionTime(rs.getTimestamp("submission_time"));
                sub.setQuestionTitle(rs.getString("question_title"));
                sub.setStudentName(rs.getString("student_name"));

                list.add(sub);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
