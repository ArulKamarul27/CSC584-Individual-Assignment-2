
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.profile.DBConnection"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Profiles</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #e8f5f2;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h1 {
            color: #087f8c;
            text-align: center;
        }

        .search-form {
            text-align: center;
            margin: 20px 0;
        }

        .search-form input {
            padding: 12px;
            width: 300px;
            max-width: 90%;
        }

        .search-form button {
            padding: 12px 20px;
            background: #087f8c;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #087f8c;
            color: white;
        }

        tr:nth-child(even) {
            background: #f2f9f8;
        }

        .empty {
            text-align: center;
            padding: 20px;
        }

        a {
            display: inline-block;
            background: #087f8c;
            color: white;
            padding: 10px 15px;
            margin-top: 10px;
            border-radius: 7px;
            text-decoration: none;
        }

        a:hover, button:hover {
            background: #065f68;
        }

        .edit-btn {
            background: #e6a23c;
            color: white;
            padding: 8px 12px;
            border-radius: 5px;
            text-decoration: none;
        }

        .edit-btn:hover {
            background: #c88725;
        }

        .delete-btn {
            background: #dc3545;
            color: white;
            padding: 8px 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .delete-btn:hover {
            background: #b02a37;
        }

        .action {
            text-align: center;
            white-space: nowrap;
        }

        .action form {
            display: inline;
            margin: 0;
        }

        .message {
            text-align: center;
            padding: 12px;
            margin: 15px 0;
            border-radius: 5px;
        }

        .success {
            background: #d4edda;
            color: #155724;
        }

        .error {
            background: #f8d7da;
            color: #721c24;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>All Student Profiles</h1>

    <!-- Success / Error Message -->
    <%
        String deleted = request.getParameter("deleted");
        String updated = request.getParameter("updated");

        if ("success".equals(deleted)) {
    %>
        <div class="message success">
            Profile deleted successfully!
        </div>
    <%
        } else if ("failed".equals(deleted)) {
    %>
        <div class="message error">
            Failed to delete profile.
        </div>
    <%
        }

        if ("success".equals(updated)) {
    %>
        <div class="message success">
            Profile updated successfully!
        </div>
    <%
        } else if ("failed".equals(updated)) {
    %>
        <div class="message error">
            Failed to update profile.
        </div>
    <%
        }
    %>

    <!-- Search Profile -->
    <form action="SearchProfileServlet" method="get"
          class="search-form">

        <input type="text"
               name="keyword"
               placeholder="Search by Name or Student ID"
               required>

        <button type="submit">Search</button>

    </form>

    <!-- Student Profiles Table -->
    <table>

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Student ID</th>
            <th>Program</th>
            <th>Email</th>
            <th>Hobbies</th>
            <th>Introduction</th>
            <th>Action</th>
        </tr>

        <%
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            boolean hasData = false;

            try {
                conn = DBConnection.getConnection();

                String sql = "SELECT * FROM profiles ORDER BY id";

                ps = conn.prepareStatement(sql);
                rs = ps.executeQuery();

                while (rs.next()) {
                    hasData = true;
        %>

        <tr>
            <td><%= rs.getInt("id") %></td>

            <td><%= rs.getString("name") %></td>

            <td><%= rs.getString("student_id") %></td>

            <td><%= rs.getString("program") %></td>

            <td><%= rs.getString("email") %></td>

            <td><%= rs.getString("hobbies") %></td>

            <td><%= rs.getString("introduction") %></td>

            <!-- Edit and Delete Buttons -->
            <td class="action">

                <a class="edit-btn"
                   href="EditProfileServlet?id=<%= rs.getInt("id") %>">
                    Edit
                </a>

                <form action="DeleteProfileServlet" method="post"
                      onsubmit="return confirm('Are you sure you want to delete this profile?');">

                    <input type="hidden" name="id"
                           value="<%= rs.getInt("id") %>">

                    <button type="submit" class="delete-btn">
                        Delete
                    </button>

                </form>

            </td>
        </tr>

        <%
                }

                if (!hasData) {
        %>

        <tr>
            <td colspan="8" class="empty">
                No profiles found.
            </td>
        </tr>

        <%
                }

            } catch (Exception e) {
        %>

        <tr>
            <td colspan="8" class="empty">
                Error: <%= e.getMessage() %>
            </td>
        </tr>

        <%
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>

    </table>

    <a href="index.html">Add New Profile</a>

</div>

</body>
</html>
