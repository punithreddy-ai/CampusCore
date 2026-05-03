package com.crud.dao;

import com.crud.model.Student;
import java.sql.*;
import java.util.*;

public class StudentDAO {

	private static final String URL = "jdbc:mysql://localhost:3306/cruddb";
    private static final String USER     = "root";
    private static final String PASSWORD = "root123";

    private Connection getConnection() throws Exception {
        System.out.println(">>> Trying to connect to MySQL...");
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
        System.out.println(">>> Connected successfully!");
        return con;
    }

    public boolean addStudent(Student s) {
        String sql = "INSERT INTO students (name, email, phone, course) VALUES (?, ?, ?, ?)";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getPhone());
            ps.setString(4, s.getCourse());
            int rows = ps.executeUpdate();
            System.out.println(">>> Rows inserted: " + rows);
            return rows > 0;
        } catch (Exception e) {
            System.out.println(">>> ERROR adding student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT * FROM students ORDER BY id DESC";
        try (Connection con = getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new Student(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("phone"),
                    rs.getString("course")
                ));
            }
            System.out.println(">>> Total students fetched: " + list.size());
        } catch (Exception e) {
            System.out.println(">>> ERROR fetching students: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public Student getStudentById(int id) {
        String sql = "SELECT * FROM students WHERE id = ?";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return new Student(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("phone"),
                rs.getString("course"));
        } catch (Exception e) {
            System.out.println(">>> ERROR getting student: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateStudent(Student s) {
        String sql = "UPDATE students SET name=?, email=?, phone=?, course=? WHERE id=?";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getPhone());
            ps.setString(4, s.getCourse());
            ps.setInt(5, s.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println(">>> ERROR updating student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteStudent(int id) {
        String sql = "DELETE FROM students WHERE id = ?";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println(">>> ERROR deleting student: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}