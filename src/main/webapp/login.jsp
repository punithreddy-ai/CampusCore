<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CampusCore — Login</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #f0f4f8; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .card { background: white; border-radius: 10px; padding: 40px; width: 380px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .logo { text-align: center; margin-bottom: 25px; }
        .logo h1 { color: #2c3e50; font-size: 22px; }
        .logo p  { color: #888; font-size: 13px; margin-top: 5px; }
        .form-group { margin-bottom: 18px; }
        label { display: block; margin-bottom: 6px; font-weight: bold; font-size: 13px; color: #555; }
        input[type=text], input[type=password] { width: 100%; padding: 11px 14px; border: 1px solid #ccc; border-radius: 6px; font-size: 14px; }
        input:focus { outline: none; border-color: #3498db; }
        .btn-login { width: 100%; padding: 12px; background: #2c3e50; color: white; border: none; border-radius: 6px; font-size: 16px; font-weight: bold; cursor: pointer; margin-top: 5px; }
        .btn-login:hover { background: #3498db; }
        .error { background: #ffe0e0; color: #c0392b; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 13px; text-align: center; }
        .footer { text-align: center; margin-top: 20px; font-size: 12px; color: #aaa; }
    </style>
</head>
<body>
<div class="card">
    <div class="logo">
        <h1>🎓 CampusCore</h1>
        <p>Academic CRUD Portal — Login</p>
    </div>

    <% String error = (String) request.getAttribute("error");
       if (error != null) { %>
        <div class="error">❌ <%= error %></div>
    <% } %>

    <form action="LoginServlet" method="post">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" placeholder="Enter username" required>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>
        </div>
        <button type="submit" class="btn-login">Login</button>
    </form>

    <div class="footer">CampusCore © 2026 — Academic Portal</div>
</div>
</body>
</html>