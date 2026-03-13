package project1.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import project1.dao.StudentDAO;

public class DeleteStudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id").trim());

            StudentDAO dao = new StudentDAO();
            boolean result = dao.deleteStudent(id);

            if (result) {
                response.sendRedirect("student/delete.jsp?success=1");
            } else {
                response.sendRedirect("student/delete.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student/delete.jsp?error=1");
        }
    }
}
