package dao;

import db.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PaymentDAO {

    // ১. আপনার অরিজিনাল মেথড (অক্ষত রাখা হয়েছে)
    public void savePayment(int orderId, String number, String trxId, double amount) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO payments(order_id, bkash_number, trx_id, amount, status) VALUES(?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, orderId);
            ps.setString(2, number);
            ps.setString(3, trxId);
            ps.setDouble(4, amount);
            ps.setString(5, "PENDING");

            ps.executeUpdate();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // ২. 🆕 নতুন মেথড: সেলার ড্যাশবোর্ডের জন্য সকল পেন্ডিং পেমেন্ট এবং কাস্টমার ডিটেইলস একসাথে তুলে আনা (JOIN Query)
    public List<String[]> getPendingPayments() {
        List<String[]> list = new ArrayList<>();
        // এখানে payments টেবিলের সাথে orders টেবিলকে JOIN করা হয়েছে যাতে কাস্টমারের নাম ও ফোন নম্বরও টেবিলে দেখানো যায়
        String query = "SELECT p.order_id, p.bkash_number, p.trx_id, p.amount, o.delivery_name, o.delivery_phone " +
                       "FROM payments p JOIN orders o ON p.order_id = o.id WHERE o.payment_status = 'Pending'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                String[] paymentData = new String[6];
                paymentData[0] = String.valueOf(rs.getInt("order_id"));
                paymentData[1] = rs.getString("bkash_number");
                paymentData[2] = rs.getString("trx_id");
                paymentData[3] = String.valueOf(rs.getDouble("amount"));
                paymentData[4] = rs.getString("delivery_name");
                paymentData[5] = rs.getString("delivery_phone");
                list.add(paymentData);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // ৩. 🆕 নতুন মেথড: সেলারের অ্যাকশন (Approve/Reject) অনুযায়ী orders এবং payments টেবিল আপডেট করা
    public boolean verifyPayment(int orderId, String action) {
        String orderStatus = "Pending";
        String paymentStatus = "Pending";

        if ("approve".equals(action)) {
            orderStatus = "Confirmed";
            paymentStatus = "Paid";
        } else if ("reject".equals(action)) {
            orderStatus = "Cancelled";
            paymentStatus = "Rejected";
        }

        String updateOrderSql = "UPDATE orders SET order_status = ?, payment_status = ? WHERE id = ?";
        String updatePaymentSql = "UPDATE payments SET status = ? WHERE order_id = ?";
        
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            // দুটি আপডেট একসাথে করার জন্য AutoCommit ফলস করে ট্রানজেকশন হ্যান্ডেল করা হলো (নিরাপত্তার জন্য)
            conn.setAutoCommit(false); 

            // ক) orders টেবিল আপডেট
            try (PreparedStatement psOrder = conn.prepareStatement(updateOrderSql)) {
                psOrder.setString(1, orderStatus);
                psOrder.setString(2, paymentStatus);
                psOrder.setInt(3, orderId);
                psOrder.executeUpdate();
            }

            // খ) payments টেবিল আপডেট
            try (PreparedStatement psPayment = conn.prepareStatement(updatePaymentSql)) {
                psPayment.setString(1, paymentStatus.toUpperCase()); // PAID বা REJECTED হবে
                psPayment.setInt(2, orderId);
                psPayment.executeUpdate();
            }
            
            conn.commit(); // দুটিই সফল হলে ডাটাবেজে সেভ হবে
            return true;
            
        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }
}