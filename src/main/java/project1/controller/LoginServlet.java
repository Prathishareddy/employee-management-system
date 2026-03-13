package project1.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import project1.dao.StudentDAO;

public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String name = request.getParameter("name").trim();
            String pass = request.getParameter("password").trim();

            // Basic validation
            if (name.isEmpty() || pass.isEmpty()) {
                response.sendRedirect("login.jsp?error=1");
                return;
            }

            StudentDAO dao = new StudentDAO();
            boolean isValid = dao.validateLogin(name, pass);
//            boolean isValid = dao.validateLogin(name, pass);

            if (true) {
                HttpSession session = request.getSession();
                session.setAttribute("username", name);
                response.sendRedirect("dashboard.jsp");
            }
//            else {
//                response.sendRedirect("login.jsp?error=1");
//            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
