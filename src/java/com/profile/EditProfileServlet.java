
package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EditProfileServlet", urlPatterns = {"/EditProfileServlet"})
public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        String sql = "SELECT * FROM profiles WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    ProfileBean profile = new ProfileBean();

                    profile.setId(rs.getInt("id"));
                    profile.setName(rs.getString("name"));
                    profile.setStudentId(rs.getString("student_id"));
                    profile.setProgram(rs.getString("program"));
                    profile.setEmail(rs.getString("email"));
                    profile.setHobbies(rs.getString("hobbies"));
                    profile.setIntroduction(rs.getString("introduction"));

                    request.setAttribute("profile", profile);

                    request.getRequestDispatcher("editProfile.jsp")
                           .forward(request, response);
                } else {
                    response.sendRedirect("viewProfiles.jsp");
                }
            }

        } catch (SQLException e) {
            throw new ServletException("Error loading profile", e);
        }
    }
}
