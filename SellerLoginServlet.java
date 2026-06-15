package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import dao.SellerDAO;
import model.Seller;

// এই ইউআরএল ম্যাপিংটি আপনার login.jsp-এর অ্যাকশন পাথের সাথে যুক্ত
@WebServlet("/SellerLoginServlet")
public class SellerLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // সেলার ডাটাবেজ ভেরিফিকেশনের জন্য DAO অবজেক্ট
    private SellerDAO sellerDAO = new SellerDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // যদি কেউ ভুল করে GET রিকোয়েস্ট পাঠায়, তাকে লগইন পেজে রিডাইরেক্ট করবে
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // login.jsp-এর সেলার ফর্ম থেকে ইনপুট নেওয়া হচ্ছে
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // ডাটাবেজের 'users' টেবিল থেকে সেলার চেক করা হচ্ছে
        Seller seller = sellerDAO.validateSeller(email, password);

        if (seller != null) {
            // লগইন সফল হলে সেশন তৈরি করা হচ্ছে
            HttpSession session = request.getSession();
            
            // sellerDashboard.jsp ফাইলের রিকোয়েস্ট অনুযায়ী সেশন অ্যাট্রিবিউট 'seller' রাখা হলো
            session.setAttribute("seller", seller); 
            
            // সফল লগইন শেষে সরাসরি সেলার ড্যাশবোর্ডে রিডাইরেক্ট
            response.sendRedirect(request.getContextPath() + "/sellerDashboard.jsp");
        } else {
            // লগইন ব্যর্থ হলে ইউআরএল-এ error=1 প্যারামিটারসহ পুনরায় লগইন পেজে ফেরত পাঠানো
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
        }
    }
}