
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.ResultSet"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Results</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf7f7;
            padding: 40px;
        }

        .container {
            background: white;
            max-width: 1100px;
            margin: auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #087f8c;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        th {
            background: #087f8c;
            color: white;
        }

        tr:nth-child(even) {
            background: #f1fbfb;
        }

        a {
            display: inline-block;
            background: #087f8c;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Search Results</h2>

    <p>
        Search keyword:
        <strong><%= request.getAttribute("keyword") %></strong>
    </p>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Student ID</th>
            <th>Program</th>
            <th>Email</th>
            <th>Hobbies</th>
            <th>Introduction</th>
        </tr>

        <%
            ResultSet rs = (ResultSet) request.getAttribute("profiles");
            boolean found = false;

            while (rs != null && rs.next()) {
                found = true;
        %>

        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("student_id") %></td>
            <td><%= rs.getString("program") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("hobbies") %></td>
            <td><%= rs.getString("introduction") %></td>
        </tr>

        <%
            }

            if (!found) {
        %>
        <tr>
            <td colspan="7" style="text-align:center;">
                No profile found.
            </td>
        </tr>
        <%
            }

            if (rs != null) {
                rs.close();
            }
        %>

    </table>

    <a href="viewProfiles.jsp">Back to All Profiles</a>
    <a href="index.html">Add New Profile</a>

</div>

</body>
</html>
