package project1.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import project1.dao.StudentDAO;
import project1.model.Student;

public class SearchStudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String idText = request.getParameter("id");

            // handle empty input
            if (idText == null || idText.trim().isEmpty()) {
                response.sendRedirect("student/search.jsp?error=1");
                return;
            }

            int id = Integer.parseInt(idText.trim());

            StudentDAO dao = new StudentDAO();
            Student s = dao.getStudentById(id);

            request.setAttribute("student", s);
            RequestDispatcher rd = request.getRequestDispatcher("student/searchResult.jsp");
            rd.forward(request, response);

        } catch (NumberFormatException e) {
            // Handles invalid number input like "abc"
            response.sendRedirect("student/search.jsp?error=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student/search.jsp?error=1");
        }
    }
}
