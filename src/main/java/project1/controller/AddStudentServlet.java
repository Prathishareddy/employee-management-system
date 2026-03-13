package project1.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import project1.dao.StudentDAO;
import project1.model.Student;

public class AddStudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            int age = Integer.parseInt(request.getParameter("age"));
            String pass = request.getParameter("password");

            Student s = new Student(id, name, age, pass);
            StudentDAO dao = new StudentDAO();

            boolean result = dao.addStudent(s);

            if (result) {
                response.sendRedirect("student/add.jsp?success=1");
            } else {
                response.sendRedirect("student/add.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student/add.jsp?error=1");
        }
    }
}
