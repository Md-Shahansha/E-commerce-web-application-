package dao;

import db.DBConnection;
import model.Order;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    // ১. নতুন অর্ডার সেভ করা — সফল হলে generated Order ID রিটার্ন করে, না হলে -1
    public int placeOrder(Order order) {
        String sql = "INSERT INTO `orders` "
                   + "(user_email, product_id, product_name, quantity, unit_price, total_amount, "
                   + " payment_method, payment_status, order_status, delivery_name, delivery_phone, delivery_address) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, order.getUserEmail());
            ps.setInt   (2, order.getProductId());
            ps.setString(3, order.getProductName());
            ps.setInt   (4, order.getQuantity());
            ps.setDouble(5, order.getUnitPrice());
            ps.setDouble(6, order.getTotalAmount());
            ps.setString(7, order.getPaymentMethod());
            ps.setString(8, order.getPaymentStatus());
            ps.setString(9, order.getOrderStatus());
            ps.setString(10, order.getDeliveryName());
            ps.setString(11, order.getDeliveryPhone());
            ps.setString(12, order.getDeliveryAddress());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        return keys.getInt(1);
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return -1;
    }

    // ২. একজন user-এর সব অর্ডার দেখা
    public List<Order> getOrdersByUser(String userEmail) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM `orders` WHERE user_email = ? ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, userEmail);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // ৩. Order ID দিয়ে একটি অর্ডার খোঁজা// Order ID দিয়ে total amount বের করা
public double getOrderAmount(int orderId) {
    String sql = "SELECT total_amount FROM `orders` WHERE id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, orderId);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble("total_amount");
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return 0;
}
    public Order getOrderById(int orderId) {
        String sql = "SELECT * FROM `orders` WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // ৪. Online payment সফল হলে payment status আপডেট করা
    public boolean updatePaymentStatus(int orderId, String paymentStatus) {
        String sql = "UPDATE `orders` SET payment_status = ? WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, paymentStatus);
            ps.setInt   (2, orderId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // ৫. Seller dashboard-এর জন্য সব অর্ডার
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM `orders` ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRow(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // Helper: ResultSet → Order object
    private Order mapRow(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId             (rs.getInt      ("id"));
        o.setUserEmail      (rs.getString   ("user_email"));
        o.setProductId      (rs.getInt      ("product_id"));
        o.setProductName    (rs.getString   ("product_name"));
        o.setQuantity       (rs.getInt      ("quantity"));
        o.setUnitPrice      (rs.getDouble   ("unit_price"));
        o.setTotalAmount    (rs.getDouble   ("total_amount"));
        o.setPaymentMethod  (rs.getString   ("payment_method"));
        o.setPaymentStatus  (rs.getString   ("payment_status"));
        o.setOrderStatus    (rs.getString   ("order_status"));
        o.setDeliveryName   (rs.getString   ("delivery_name"));
        o.setDeliveryPhone  (rs.getString   ("delivery_phone"));
        o.setDeliveryAddress(rs.getString   ("delivery_address"));
        o.setOrderDate      (rs.getTimestamp("order_date"));
        return o;
    }
}
