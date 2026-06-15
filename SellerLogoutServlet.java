package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SellerLogoutServlet")
public class SellerLogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // বর্তমান সেশনটি খুঁজে বের করা
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // সেশনের সমস্ত ডাটা মুছে ফেলা
        }
        
        // লগআউট শেষে লগইন পেজে ফেরত পাঠানো
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}