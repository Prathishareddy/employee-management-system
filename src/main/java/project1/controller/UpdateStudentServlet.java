package project1.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import project1.dao.StudentDAO;
import project1.model.Student;

public class UpdateStudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get parameters safely
            String idText = request.getParameter("id");
            String name = request.getParameter("name").trim();
            String ageText = request.getParameter("age");

            // Basic validation
            if (idText == null || idText.trim().isEmpty() ||
                name == null || name.isEmpty() ||
                ageText == null || ageText.trim().isEmpty()) {

                response.sendRedirect("student/update.jsp?error=1");
                return;
            }

            // Convert to numbers safely
            int id = Integer.parseInt(idText.trim());
            int age = Integer.parseInt(ageText.trim());

            // Prepare object
            Student s = new Student();
            s.setId(id);
            s.setName(name);
            s.setAge(age);

            // DAO call
            StudentDAO dao = new StudentDAO();
            boolean result = dao.updateStudent(s);

            if (result) {
                // Update successful → show result page
                response.sendRedirect("student/updateResult.jsp?id=" + id);
            } else {
                // Update failed
                response.sendRedirect("student/update.jsp?error=1");
            }

        } catch (NumberFormatException e) {
            // If ID/age is not numeric
            response.sendRedirect("student/update.jsp?error=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student/update.jsp?error=1");
        }
    }
}
