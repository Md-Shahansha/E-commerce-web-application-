package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.SellerDAO; // অথবা আপনার OrderDAO থাকলে সেটি ব্যবহার করুন
import model.SellerOrder;

@WebServlet("/OrderStatusServlet")
public class OrderStatusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("sellerOrders".equals(action)) {
            // আপনার DAO থেকে অর্ডার লিস্ট নিয়ে আসার লজিক
            // List<SellerOrder> orderList = orderDAO.getOrdersBySellerId(sellerId);
            
            // সাময়িকভাবে এটি ড্যাশবোর্ডে বা একটি নির্দিষ্ট order.jsp পেজে রিডাইরেক্ট করতে পারে
            request.setAttribute("statusMessage", "Order feature loaded successfully!");
            request.getRequestDispatcher("/sellerDashboard.jsp").forward(request, response);
        }
    }
}