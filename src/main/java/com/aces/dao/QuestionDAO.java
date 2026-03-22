package com.aces.dao;

import com.aces.model.Question;
import com.aces.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuestionDAO {

    public int addQuestion(Question q) {
        String query = "INSERT INTO Questions (title, description, input_format, output_format, total_marks) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {

            stmt.setString(1, q.getTitle());
            stmt.setString(2, q.getDescription());
            stmt.setString(3, q.getInputFormat());
            stmt.setString(4, q.getOutputFormat());
            stmt.setInt(5, q.getTotalMarks());

            stmt.executeUpdate();

            ResultSet rs = stmt.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1); // Return generated question_id
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public List<Question> getAllQuestions() {
        List<Question> list = new ArrayList<>();
        String query = "SELECT * FROM Questions";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query);
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                list.add(new Question(
                        rs.getInt("question_id"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("input_format"),
                        rs.getString("output_format"),
                        rs.getInt("total_marks")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Question getQuestionById(int id) {
        String query = "SELECT * FROM Questions WHERE question_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new Question(
                        rs.getInt("question_id"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("input_format"),
                        rs.getString("output_format"),
                        rs.getInt("total_marks"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean deleteQuestion(int id) {
        String query = "DELETE FROM Questions WHERE question_id = ?";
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
