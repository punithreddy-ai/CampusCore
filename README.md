# 🎓 CampusCore — Academic CRUD Portal

A full-stack web application built with **JSP, Servlet, JDBC and MySQL**, 
deployed on **Apache Tomcat**. CampusCore allows you to manage student 
records with full CRUD operations and user authentication.

---

## 📋 Table of Contents
- [About](#about)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Database Setup](#database-setup)
- [How to Run](#how-to-run)
- [Login Credentials](#login-credentials)
- [Screenshots](#screenshots)
- [CRUD Operations](#crud-operations)

---

## 📖 About

CampusCore is a **Student Management System** that demonstrates the use of:
- Java Servlets as Controllers
- JSP pages as Views
- JDBC for database connectivity
- MySQL as the backend database
- Apache Tomcat as the web server
- Session management for authentication

---

## ✨ Features

| Feature | Description |
|---|---|
| 🔐 Login System | Secure login with session management |
| ➕ Add Student | Add new student with validation |
| 📋 View Students | Display all students in a table |
| ✏️ Edit Student | Update existing student details |
| 🗑️ Delete Student | Remove student with confirmation |
| 🚪 Logout | Secure session logout |
| ✅ Validation | Phone accepts numbers only, Name/Department accept characters only |
| 🏫 Department Dropdown | Choose from CSE, ISE, AIML, ECE, VLSI, MECH, CIVIL |

---

## 🛠️ Tech Stack

| Technology | Usage |
|---|---|
| **Java** | Backend logic |
| **JSP** | Frontend views |
| **Servlet** | Controller layer |
| **JDBC** | Database connectivity |
| **MySQL** | Database |
| **Apache Tomcat 9.0** | Web server |
| **Eclipse IDE** | Development environment |
| **HTML/CSS** | Styling |

---

## 📁 Project Structure

```
CampusCore/
├── src/main/java/
│   └── com/crud/
│       ├── model/
│       │   ├── Student.java
│       │   └── User.java
│       ├── dao/
│       │   ├── StudentDAO.java
│       │   └── UserDAO.java
│       └── servlet/
│           ├── StudentServlet.java
│           └── LoginServlet.java
└── src/main/webapp/
    ├── login.jsp
    ├── index.jsp
    ├── edit.jsp
    └── WEB-INF/
        ├── web.xml
        └── lib/
            └── mysql-connector-java-8.0.28.jar
```

---

## 🗄️ Database Setup

Run the following SQL in **MySQL Workbench** or **MySQL Command Line**:

```sql
CREATE DATABASE IF NOT EXISTS cruddb;

USE cruddb;

CREATE TABLE IF NOT EXISTS students (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    name   VARCHAR(100) NOT NULL,
    email  VARCHAR(100) NOT NULL,
    phone  VARCHAR(15)  NOT NULL,
    course VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL UNIQUE,
    password VARCHAR(50)  NOT NULL
);

INSERT INTO users (username, password) VALUES
('admin', 'admin123'),
('punit', 'root123');
```

---

## 🚀 How to Run

### Prerequisites
- Java JDK 8 or higher
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat 9.0
- MySQL 8.0
- mysql-connector-java-8.0.28.jar

### Steps

1. **Clone the repository:**
```
git clone https://github.com/YOUR_USERNAME/CampusCore.git
```

2. **Import into Eclipse:**
   - File → Import → Existing Projects into Workspace
   - Select the cloned folder
   - Click Finish

3. **Set up MySQL:**
   - Run the SQL script above in MySQL Workbench

4. **Configure database credentials in StudentDAO.java and UserDAO.java:**
```java
private static final String URL      = "jdbc:mysql://localhost:3306/cruddb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String USER     = "root";
private static final String PASSWORD = "your_password";
```

5. **Add MySQL JAR to:**
   - `WEB-INF/lib/`
   - `Tomcat/lib/`
   - `Tomcat/wtpwebapps/CampusCore/WEB-INF/lib/`

6. **Run on Server:**
   - Right-click CampusCore → Run As → Run on Server
   - Select Apache Tomcat v9.0
   - Click Finish

7. **Open in browser:**
```
http://localhost:8080/CampusCore/StudentServlet
```

---

## 🔐 Login Credentials

| Username | Password |
|---|---|
| admin | admin123 |
| punit | root123 |

---

## 📊 CRUD Operations

| Operation | Method | URL |
|---|---|---|
| View All Students | GET | /StudentServlet |
| Add Student | POST | /StudentServlet |
| Edit Student | GET | /StudentServlet?action=edit&id={id} |
| Update Student | POST | /StudentServlet |
| Delete Student | GET | /StudentServlet?action=delete&id={id} |
| Login | POST | /LoginServlet |
| Logout | GET | /StudentServlet?action=logout |

---

## 👨‍💻 Developer

- **Name:** Punitreddy K R
- **Project:** CampusCore — Academic CRUD Portal
- **Year:** 2026

---

*Built with ❤️ using JSP, Servlet, JDBC and MySQL*
