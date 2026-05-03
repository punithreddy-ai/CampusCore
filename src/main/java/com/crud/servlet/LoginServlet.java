package com.crud.servlet;

import com.crud.dao.UserDAO;
import com.crud.model.User;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    private UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        User user = dao.validateUser(username, password);

        if (user != null) {
            // Login success — create session
            HttpSession session = req.getSession();
            session.setAttribute("loggedUser", user.getUsername());
            res.sendRedirect("StudentServlet");
        } else {
            // Login failed
            req.setAttribute("error", "Invalid username or password!");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("login.jsp");
    }
}