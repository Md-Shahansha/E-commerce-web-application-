package servlet;

import dao.OrderDAO;
import dao.ProductDAO;
import model.Order;
import model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    // GET → checkout.jsp দেখানোর আগে product info load করা (আপনার অরিজিনাল কোড)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String productIdStr  = request.getParameter("productId");
        String paymentMethod = request.getParameter("paymentMethod");

        if (productIdStr == null || paymentMethod == null) {
            response.sendRedirect(request.getContextPath() + "/userDashboard.jsp");
            return;
        }

        try {
            int productId = Integer.parseInt(productIdStr);
            Product product = new ProductDAO().getProductById(productId);

            if (product == null) {
                response.sendRedirect(request.getContextPath() + "/userDashboard.jsp");
                return;
            }

            request.setAttribute("product", product);
            request.setAttribute("paymentMethod", paymentMethod);
            request.getRequestDispatcher("/checkout.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/userDashboard.jsp");
        }
    }

    // POST → Form Submit → Order Save → Show bKash inline inside checkout.jsp
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String userEmail = (String) session.getAttribute("user");

        try {
            int    productId     = Integer.parseInt(request.getParameter("productId"));
            int    quantity      = Integer.parseInt(request.getParameter("quantity"));
            String paymentMethod = request.getParameter("paymentMethod");
            String deliveryName  = request.getParameter("deliveryName");
            String deliveryPhone = request.getParameter("deliveryPhone");
            String deliveryAddr  = request.getParameter("deliveryAddress");

            Product product = new ProductDAO().getProductById(productId);

            if (product == null) {
                response.sendRedirect(request.getContextPath() + "/userDashboard.jsp");
                return;
            }

            double totalAmount = product.getPrice() * quantity;

            // অর্ডার অবজেক্ট রেডি করা
            Order order = new Order();
            order.setUserEmail      (userEmail);
            order.setProductId      (productId);
            order.setProductName    (product.getName());
            order.setQuantity       (quantity);
            order.setUnitPrice      (product.getPrice());
            order.setTotalAmount    (totalAmount);
            order.setPaymentMethod  (paymentMethod);
            order.setDeliveryName   (deliveryName);
            order.setDeliveryPhone  (deliveryPhone);
            order.setDeliveryAddress(deliveryAddr);
            order.setOrderStatus    ("Pending");
            order.setPaymentStatus  ("cod".equals(paymentMethod) ? "Unpaid" : "Pending");

            // ডাটাবেজে অর্ডার প্লেস করা এবং আইডি রিট্রিভ করা
            int newOrderId = new OrderDAO().placeOrder(order);

            if (newOrderId == -1) {
                request.setAttribute("error", "Order place করতে সমস্যা হয়েছে। আবার চেষ্টা করুন।");
                request.setAttribute("product", product);
                request.setAttribute("paymentMethod", paymentMethod);
                request.getRequestDispatcher("/checkout.jsp").forward(request, response);
                return;
            }

            // 🎯 CRITICAL FIX FOR BKASH INLINE FORM:
            if ("online".equals(paymentMethod)) {
                // পেজ পরিবর্তন না করে ডেটাসহ আবার checkout.jsp-তেই ফরওয়ার্ড করা হচ্ছে
                request.setAttribute("product", product);
                request.setAttribute("paymentMethod", paymentMethod);
                request.setAttribute("showBkash", true); // 👈 এই ফ্ল্যাগটি JSP-তে বিকাশ ফর্ম অন করবে
                request.setAttribute("generatedOrderId", newOrderId); // 👈 লাইভ অর্ডার আইডি পাস করা হলো
                
                request.getRequestDispatcher("/checkout.jsp").forward(request, response);
            } else {
                // Cash on Delivery হলে আগের মতোই কনফার্মেশন পেজে রিডাইরেক্ট হবে
                response.sendRedirect(request.getContextPath() 
                        + "/orderConfirmation.jsp?orderId=" + newOrderId);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/userDashboard.jsp?error=order_failed");
        }
    }
}