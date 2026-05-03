<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.crud.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CampusCore — Edit Student</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; }
        header { background: #2c3e50; color: white; padding: 18px 30px; font-size: 22px; font-weight: bold; display: flex; justify-content: space-between; align-items: center; }
        .container { max-width: 500px; margin: 50px auto; padding: 0 20px; }
        .card { background: white; border-radius: 8px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.12); }
        .card h2 { margin-bottom: 20px; color: #2c3e50; }
        .form-group { margin-bottom: 16px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; font-size: 13px; color: #555; }
        input[type=text], input[type=email], input[type=tel], select {
            width: 100%; padding: 10px 12px;
            border: 1px solid #ccc; border-radius: 5px; font-size: 14px;
        }
        input:focus, select:focus { outline: none; border-color: #3498db; }
        .btn-row { display: flex; gap: 10px; margin-top: 20px; }
        .btn { flex: 1; padding: 11px; border: none; border-radius: 5px; cursor: pointer; font-size: 15px; font-weight: bold; }
        .btn-update { background: #27ae60; color: white; }
        .btn-cancel { background: #95a5a6; color: white; text-decoration: none; display: flex; align-items: center; justify-content: center; }
        .btn:hover { opacity: 0.85; }
    </style>
</head>
<body>

<header>
    <span>🎓 CampusCore — Academic CRUD Portal</span>
    <a href="StudentServlet?action=logout">
        <button style="padding:8px 18px; background:#e74c3c; color:white; border:none; border-radius:5px; cursor:pointer; font-weight:bold;">
            🚪 Logout
        </button>
    </a>
</header>

<div class="container">
    <div class="card">
        <h2>✏️ Edit Student</h2>

        <% Student st = (Student) request.getAttribute("student"); %>

        <form action="StudentServlet" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id"     value="<%= st.getId() %>">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" value="<%= st.getName() %>" required
                       oninput="this.value=this.value.replace(/[^a-zA-Z\s]/g,'')">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" value="<%= st.getEmail() %>" required>
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="tel" name="phone" value="<%= st.getPhone() %>" required
                       oninput="this.value=this.value.replace(/[^0-9]/g,'').slice(0,10)"
                       maxlength="10">
            </div>

            <div class="form-group">
                <label>Department</label>
                <select name="course" required>
                    <option value="CSE"  <%= st.getCourse().equals("CSE")  ? "selected" : "" %>>CSE</option>
                    <option value="ISE"  <%= st.getCourse().equals("ISE")  ? "selected" : "" %>>ISE</option>
                    <option value="AIML" <%= st.getCourse().equals("AIML") ? "selected" : "" %>>AIML</option>
                    <option value="ECE"  <%= st.getCourse().equals("ECE")  ? "selected" : "" %>>ECE</option>
                    <option value="VLSI" <%= st.getCourse().equals("VLSI") ? "selected" : "" %>>VLSI</option>
                    <option value="MECH" <%= st.getCourse().equals("MECH") ? "selected" : "" %>>MECH</option>
                    <option value="CIVIL"<%= st.getCourse().equals("CIVIL")? "selected" : "" %>>CIVIL</option>
                </select>
            </div>

            <div class="btn-row">
                <button type="submit" class="btn btn-update">💾 Update</button>
                <a href="StudentServlet" class="btn btn-cancel">✖ Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>