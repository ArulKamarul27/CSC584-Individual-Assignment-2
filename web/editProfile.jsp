
<%@page import="com.profile.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");

    if (profile == null) {
        response.sendRedirect("viewProfiles.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Profile</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf6f3;
            padding: 30px;
        }

        .container {
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
        }

        h2 {
            text-align: center;
            color: #087f72;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            box-sizing: border-box;
        }

        button {
            margin-top: 20px;
            padding: 12px 20px;
            background: #087f72;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .back {
            display: inline-block;
            margin-left: 10px;
            color: #087f72;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Edit Student Profile</h2>

    <form action="UpdateProfileServlet" method="post">

        <input type="hidden" name="id"
               value="<%= profile.getId() %>">

        <label>Name</label>
        <input type="text" name="name"
               value="<%= profile.getName() %>" required>

        <label>Student ID</label>
        <input type="text" name="studentId"
               value="<%= profile.getStudentId() %>" required>

        <label>Program</label>
        <input type="text" name="program"
               value="<%= profile.getProgram() %>">

        <label>Email</label>
        <input type="email" name="email"
               value="<%= profile.getEmail() %>">

        <label>Hobbies</label>
        <input type="text" name="hobbies"
               value="<%= profile.getHobbies() %>">

        <label>Introduction</label>
        <textarea name="introduction" rows="5"><%= profile.getIntroduction() %></textarea>

        <button type="submit">Update Profile</button>

        <a class="back" href="viewProfiles.jsp">Cancel</a>

    </form>

</div>

</body>
</html>
