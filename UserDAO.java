
package dao;

import db.DBConnection;
import java.sql.*;

public class UserDAO {

    // LOGIN
    public String validateUser(String email, String password) {

        String role = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                "SELECT role FROM users WHERE email=? AND password=?";

            PreparedStatement ps =
                con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){

                role = rs.getString("role");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return role;
    }

    // SIGNUP
    public boolean addUser(String email,
                           String password,
                           String role) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                "INSERT INTO users(email,password,role) VALUES(?,?,?)";

            PreparedStatement ps =
                con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);
            ps.setString(3, role);

            int row = ps.executeUpdate();

            return row > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}