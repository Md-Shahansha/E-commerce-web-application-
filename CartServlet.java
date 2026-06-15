package servlet; // আপনার প্রজেক্টের প্যাকেজ নাম দিন

import dao.ProductDAO;
import model.Product;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // ১. ইউজার লগইন আছে কিনা চেক
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String productIdStr = request.getParameter("productId");

        // সেশন থেকে কার্ট ম্যাপ নিয়ে আসা (যদি না থাকে তবে নতুন ম্যাপ তৈরি)
        // Key = Product ID, Value = Quantity
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
        }

        if (productIdStr != null && !productIdStr.isEmpty()) {
            int productId = Integer.parseInt(productIdStr);

            if ("add".equalsIgnoreCase(action) || action == null) {
                // কার্টে প্রোডাক্ট আগে থেকে থাকলে পরিমাণ ১ বাড়াবে, না থাকলে নতুন যোগ করবে
                cart.put(productId, cart.getOrDefault(productId, 0) + 1);
            } else if ("remove".equalsIgnoreCase(action)) {
                // কার্ট থেকে সম্পূর্ণ রিমুভ করা
                cart.remove(productId);
            } else if ("decrease".equalsIgnoreCase(action)) {
                // পরিমাণ ১ কমানো
                if (cart.containsKey(productId)) {
                    int qty = cart.get(productId);
                    if (qty > 1) {
                        cart.put(productId, qty - 1);
                    } else {
                        cart.remove(productId);
                    }
                }
            }
        }

        // আপডেট হওয়া কার্টটি পুনরায় সেশনে সেট করা
        session.setAttribute("cart", cart);
        
        // কাজ শেষ হলে সরাসরি কার্ট পেজে পাঠিয়ে দেওয়া
        response.sendRedirect("cart.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}