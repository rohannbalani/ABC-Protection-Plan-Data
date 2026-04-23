package com.abc.dao;
import com.abc.model.User;
import com.abc.util.DBConnection;
import com.abc.util.PasswordUtil;
import java.sql.*;
import java.util.*;

public class UserDAO {

    public boolean registerUser(User u) throws SQLException {
        String sql = "INSERT INTO users(username,password,full_name,email,cellphone,address,role) VALUES(?,?,?,?,?,?,'customer')";
        try (Connection c=DBConnection.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            ps.setString(1,u.getUsername()); ps.setString(2,PasswordUtil.hashPassword(u.getPassword()));
            ps.setString(3,u.getFullName()); ps.setString(4,u.getEmail());
            ps.setString(5,u.getCellphone()); ps.setString(6,u.getAddress());
            return ps.executeUpdate()>0;
        }
    }

    public User loginUser(String username, String password) throws SQLException {
        String sql = "SELECT * FROM users WHERE username=?";
        try (Connection c=DBConnection.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            ps.setString(1,username);
            ResultSet rs=ps.executeQuery();
            if (rs.next() && PasswordUtil.verifyPassword(password, rs.getString("password")))
                return map(rs);
        }
        return null;
    }

    public List<User> getAllUsers() throws SQLException {
        List<User> list=new ArrayList<>();
        String sql="SELECT * FROM users WHERE role='customer' ORDER BY created_at DESC";
        try(Connection c=DBConnection.getConnection(); Statement st=c.createStatement(); ResultSet rs=st.executeQuery(sql))
        { while(rs.next()) list.add(map(rs)); }
        return list;
    }

    public List<User> searchUsers(String kw) throws SQLException {
        List<User> list=new ArrayList<>();
        String sql="SELECT * FROM users WHERE role='customer' AND (username LIKE ? OR full_name LIKE ? OR email LIKE ?)";
        try(Connection c=DBConnection.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            String k="%"+kw+"%"; ps.setString(1,k); ps.setString(2,k); ps.setString(3,k);
            ResultSet rs=ps.executeQuery(); while(rs.next()) list.add(map(rs));
        }
        return list;
    }

    public int countUsers() throws SQLException {
        try(Connection c=DBConnection.getConnection(); Statement st=c.createStatement();
            ResultSet rs=st.executeQuery("SELECT COUNT(*) FROM users WHERE role='customer'"))
        { return rs.next()?rs.getInt(1):0; }
    }

    private User map(ResultSet rs) throws SQLException {
        User u=new User();
        u.setUserId(rs.getInt("user_id")); u.setUsername(rs.getString("username"));
        u.setFullName(rs.getString("full_name")); u.setEmail(rs.getString("email"));
        u.setCellphone(rs.getString("cellphone")); u.setAddress(rs.getString("address"));
        u.setRole(rs.getString("role")); u.setCreatedAt(rs.getTimestamp("created_at"));
        return u;
    }
}
