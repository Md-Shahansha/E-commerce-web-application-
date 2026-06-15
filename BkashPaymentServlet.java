package servlet;

import dao.PaymentDAO;
import dao.OrderDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// এই অ্যানোটেশনটি বাধ্যতামূলক যাতে JSP ফর্ম এটিকে খুঁজে পায়
@WebServlet("/BkashPaymentServlet")
public class BkashPaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            String bkashNumber = request.getParameter("bkashNumber");
            String trxId = request.getParameter("trxId");

            OrderDAO orderDAO = new OrderDAO();
            PaymentDAO paymentDAO = new PaymentDAO();

            // অর্ডার অ্যামাউন্ট তুলে আনা
            double amount = orderDAO.getOrderAmount(orderId);

            // ডাটাবেজে PENDING হিসেবে সেভ করা
            paymentDAO.savePayment(orderId, bkashNumber, trxId, amount);

            // সফল হলে পেন্ডিং পেজে পাঠানো (পাথের শুরুতে '/' নিশ্চিত করা হলো)
            response.sendRedirect(request.getContextPath() + "/paymentPending.jsp?orderId=" + orderId);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Payment Processing Error: " + e.getMessage());
        }
    }
}