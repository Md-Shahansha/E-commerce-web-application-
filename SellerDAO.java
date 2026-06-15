package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import db.DBConnection;
import model.Seller;

public class SellerDAO {

    public Seller validateSeller(String email, String password) {
        Seller seller = null;
        
        // 'users' টেবিল থেকে শুধুমাত্র 'seller' রোল চেক করার কুয়েরি
        String sql = "SELECT * FROM users WHERE email = ? AND password = ? AND role = 'seller'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, email);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    seller = new Seller();
                    
                    // ১. এখানে 'setId' এর পরিবর্তে 'setSellerId' ব্যবহার করা হয়েছে
                    // ডাটাবেজের 'id' পূর্ণসংখ্যাটি সরাসরি আপনার মডেলে সেট হয়ে যাবে
                    seller.setSellerId(rs.getInt("id")); 
                    
                    // ২. সেলারের ইমেইল সেট করা হচ্ছে
                    seller.setEmail(rs.getString("email"));
                }
            }
        } catch (Exception e) {
            System.out.println("SellerDAO Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        return seller;
    }
}