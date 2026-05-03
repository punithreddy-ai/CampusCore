<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.crud.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CampusCore — Academic CRUD Portal</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; color: #333; }
        header { background: #2c3e50; color: white; padding: 18px 30px; font-size: 22px; font-weight: bold; }
        .container { max-width: 1100px; margin: 30px auto; padding: 0 20px; }
        .card { background: white; border-radius: 8px; padding: 24px; margin-bottom: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .card h2 { margin-bottom: 16px; color: #2c3e50; font-size: 18px; }
        .form-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px; margin-bottom: 14px; }
        input[type=text], input[type=email] { width: 100%; padding: 9px 12px; border: 1px solid #ccc; border-radius: 5px; font-size: 14px; }
        input:focus { outline: none; border-color: #3498db; }
        .btn { padding: 9px 22px; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; font-weight: bold; }
        .btn-add    { background: #27ae60; color: white; }
        .btn-edit   { background: #3498db; color: white; }
        .btn-delete { background: #e74c3c; color: white; }
        .btn:hover  { opacity: 0.85; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        thead { background: #2c3e50; color: white; }
        th, td { padding: 13px 16px; text-align: left; font-size: 14px; }
        tr:nth-child(even) { background: #f8f9fa; }
        tr:hover { background: #eaf4fb; }
        td .btn { padding: 6px 14px; margin-right: 4px; }
        .badge { background: #3498db; color: white; padding: 3px 10px; border-radius: 12px; font-size: 12px; }
        .empty-msg { text-align: center; color: #888; padding: 30px; font-size: 15px; }
    </style>
</head>
<body>
<header style="display:flex; justify-content:space-between; align-items:center;">
    <span>🎓 CampusCore — Academic CRUD Portal</span>
    <a href="StudentServlet?action=logout">
        <button style="padding:8px 18px; background:#e74c3c; color:white; border:none; border-radius:5px; cursor:pointer; font-weight:bold;">
            🚪 Logout
        </button>
    </a>
</header>
<div class="card">
    <h2>➕ Add New Student</h2>
    <form action="StudentServlet" method="post">
        <input type="hidden" name="action" value="add">
        <div class="form-grid">
            <input type="text" name="name" placeholder="Full Name" required
                   oninput="this.value=this.value.replace(/[^a-zA-Z\s]/g,'')">
            <input type="email" name="email" placeholder="Email" required>
            <input type="tel" name="phone" placeholder="Phone Number" required
                   oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,10)"
                   maxlength="10">
            <select name="course" required>
                <option value="" disabled selected>Select Department</option>
                <option value="CSE">CSE</option>
                <option value="ISE">ISE</option>
                <option value="AIML">AIML</option>
                <option value="ECE">ECE</option>
                <option value="VLSI">VLSI</option>
                <option value="MECH">MECH</option>
                <option value="CIVIL">CIVIL</option>
            </select>
        </div>
        <button type="submit" class="btn btn-add">Add Student</button>
    </form>
</div>
    <%
        List<Student> students = (List<Student>) request.getAttribute("students");
    %>
    <table>
        <thead>
            <tr>
                <th>#</th><th>Name</th><th>Email</th><th>Phone</th><th>Department</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <% if (students == null || students.isEmpty()) { %>
            <tr><td colspan="6" class="empty-msg">No students found. Add one above!</td></tr>
        <% } else { int sno = 1; for (Student st : students) { %>
            <tr>
                <td><%= sno++ %></td>
                <td><strong><%= st.getName() %></strong></td>
                <td><%= st.getEmail() %></td>
                <td><%= st.getPhone() %></td>
                <td><span class="badge"><%= st.getCourse() %></span></td>
                <td>
                    <a href="StudentServlet?action=edit&id=<%= st.getId() %>">
                        <button class="btn btn-edit">✏ Edit</button>
                    </a>
                    <a href="StudentServlet?action=delete&id=<%= st.getId() %>"
                       onclick="return confirm('Delete this student?')">
                        <button class="btn btn-delete">🗑 Delete</button>
                    </a>
                </td>
            </tr>
        <% } } %>
        </tbody>
    </table>
</div>
</body>
</html>