package servlet;

import dao.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        UserDAO dao =
                new UserDAO();

        String role =
                dao.validateUser(email, password);

        if (role != null) {

            HttpSession session =
                    request.getSession();

            session.setAttribute("user", email);
            session.setAttribute("role", role);

            if ("seller".equals(role)) {

                response.sendRedirect(
                        "sellerDashboard.jsp");

            } else {

                response.sendRedirect(
                        "userDashboard.jsp");
            }

        } else {

            response.getWriter()
                    .println("Invalid Login ❌");
        }
    }
}