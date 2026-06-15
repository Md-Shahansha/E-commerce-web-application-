package servlet;

import dao.UserDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        String role =
                request.getParameter("role");

        UserDAO dao =
                new UserDAO();

        if (dao.addUser(email, password, role)) {

            response.sendRedirect("login.jsp");

        } else {

            response.getWriter()
                    .println("Signup Failed");

        }
    }
}