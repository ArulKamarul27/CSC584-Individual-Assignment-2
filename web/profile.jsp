
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.profile.ProfileBean"%>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #e8f5f2;
            margin: 0;
            padding: 40px 15px;
        }

        .container {
            max-width: 650px;
            margin: auto;
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h1 {
            color: #087f8c;
            text-align: center;
        }

        .success {
            color: #218838;
            text-align: center;
            margin-bottom: 25px;
        }

        .detail {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }

        .label {
            font-weight: bold;
            color: #087f8c;
        }

        .buttons {
            text-align: center;
            margin-top: 25px;
        }

        a {
            display: inline-block;
            background: #087f8c;
            color: white;
            padding: 12px 20px;
            margin: 5px;
            border-radius: 7px;
            text-decoration: none;
        }

        a:hover {
            background: #065f68;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Profile Successfully Saved!</h1>

    <p class="success">
        Your profile information has been stored in the database.
    </p>

    <% if (profile != null) { %>

        <div class="detail">
            <span class="label">Name:</span>
            <%= profile.getName() %>
        </div>

        <div class="detail">
            <span class="label">Student ID:</span>
            <%= profile.getStudentId() %>
        </div>

        <div class="detail">
            <span class="label">Program:</span>
            <%= profile.getProgram() %>
        </div>

        <div class="detail">
            <span class="label">Email:</span>
            <%= profile.getEmail() %>
        </div>

        <div class="detail">
            <span class="label">Hobbies:</span>
            <%= profile.getHobbies() %>
        </div>

        <div class="detail">
            <span class="label">Introduction:</span>
            <%= profile.getIntroduction() %>
        </div>

    <% } else { %>

        <p>Profile information is not available.</p>

    <% } %>

    <div class="buttons">
        <a href="index.html">Add Another Profile</a>
        <a href="viewProfiles.jsp">View All Profiles</a>
    </div>

</div>

</body>
</html>
