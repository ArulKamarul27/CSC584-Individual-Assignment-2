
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

@WebServlet(name = "SearchProfileServlet", urlPatterns = {"/SearchProfileServlet"})
public class SearchProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        String sql = "SELECT * FROM profiles "
                   + "WHERE LOWER(name) LIKE ? "
                   + "OR LOWER(student_id) LIKE ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String searchValue = "%" + keyword.toLowerCase() + "%";

            ps.setString(1, searchValue);
            ps.setString(2, searchValue);

            ResultSet rs = ps.executeQuery();

            request.setAttribute("profiles", rs);
            request.setAttribute("keyword", keyword);

            request.getRequestDispatcher("searchResults.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Error searching profiles", e);
        }
    }
}
