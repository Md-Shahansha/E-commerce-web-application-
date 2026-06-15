package servlet;

import dao.PaymentDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SellerPaymentServlet")
public class SellerPaymentServlet extends HttpServlet {

    // GET Request-এ পেন্ডিং পement এর লিস্ট নিয়ে ড্যাশবোর্ডে পাঠানো
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // সেলার সেশন ভেরিফিকেশন (প্রয়োজন হলে আপনার মতো করে কোড মডিফাই করতে পারেন)
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("seller") == null) { 
            // আপনার সেলার সেশন অ্যাট্রিবিউটের নাম 'seller' না হলে সেটি দিন
        }

        PaymentDAO paymentDAO = new PaymentDAO();
        request.setAttribute("pendingPayments", paymentDAO.getPendingPayments());
        
        // আপনার সেলার পেমেন্ট ভেরিফিকেশন পেজে ফরওয়ার্ড করা
        request.getRequestDispatcher("/sellerPaymentVerify.jsp").forward(request, response);
    }

    // POST Request-এ Approve বা Reject রিকোয়েস্ট প্রসেস করা
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            String action = request.getParameter("action"); // 'approve' অথবা 'reject'

            PaymentDAO paymentDAO = new PaymentDAO();
            boolean success = paymentDAO.verifyPayment(orderId, action);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/SellerPaymentServlet?status=success");
            } else {
                response.sendRedirect(request.getContextPath() + "/SellerPaymentServlet?status=failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SellerPaymentServlet?status=error");
        }
    }
}