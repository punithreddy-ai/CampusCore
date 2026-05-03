package com.crud.servlet;

import com.crud.dao.StudentDAO;
import com.crud.model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class StudentServlet extends HttpServlet {

    private StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // ── Session Check ──────────────────────────────────────
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "edit":
                int editId = Integer.parseInt(req.getParameter("id"));
                Student s = dao.getStudentById(editId);
                req.setAttribute("student", s);
                req.getRequestDispatcher("edit.jsp").forward(req, res);
                break;

            case "delete":
                int delId = Integer.parseInt(req.getParameter("id"));
                dao.deleteStudent(delId);
                res.sendRedirect("StudentServlet");
                break;

            case "logout":
                session.invalidate();
                res.sendRedirect("login.jsp");
                break;

            default:
                List<Student> students = dao.getAllStudents();
                req.setAttribute("students", students);
                req.getRequestDispatcher("index.jsp").forward(req, res);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // ── Session Check ──────────────────────────────────────
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String name   = req.getParameter("name");
        String email  = req.getParameter("email");
        String phone  = req.getParameter("phone");
        String course = req.getParameter("course");

        if ("add".equals(action)) {
            dao.addStudent(new Student(0, name, email, phone, course));
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            dao.updateStudent(new Student(id, name, email, phone, course));
        }

        res.sendRedirect("StudentServlet");
    }
}