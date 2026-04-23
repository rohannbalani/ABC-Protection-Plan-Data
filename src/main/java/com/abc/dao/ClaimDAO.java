package com.abc.dao;
import com.abc.model.Claim;
import com.abc.util.DBConnection;
import java.sql.*;
import java.sql.Date;
import java.util.*;

public class ClaimDAO {

    public int countClaims(int regId) throws SQLException {
        try(Connection c=DBConnection.getConnection();
            PreparedStatement ps=c.prepareStatement("SELECT COUNT(*) FROM claims WHERE reg_id=?")) {
            ps.setInt(1,regId); ResultSet rs=ps.executeQuery();
            return rs.next()?rs.getInt(1):0;
        }
    }

    /** Returns false if 3-claim limit already reached. */
    public boolean addClaim(int regId,Date dateOfClaim,String description) throws SQLException {
        if(countClaims(regId)>=3) return false;
        String sql="INSERT INTO claims(reg_id,date_of_claim,description) VALUES(?,?,?)";
        try(Connection c=DBConnection.getConnection(); PreparedStatement ps=c.prepareStatement(sql)) {
            ps.setInt(1,regId); ps.setDate(2,dateOfClaim); ps.setString(3,description);
            return ps.executeUpdate()>0;
        }
    }

    public List<Claim> getClaimsByProduct(int regId) throws SQLException {
        List<Claim> list=new ArrayList<>();
        try(Connection c=DBConnection.getConnection();
            PreparedStatement ps=c.prepareStatement("SELECT * FROM claims WHERE reg_id=? ORDER BY submitted_at DESC")) {
            ps.setInt(1,regId); ResultSet rs=ps.executeQuery();
            while(rs.next()) list.add(mapClaim(rs));
        }
        return list;
    }

    public List<Claim> getAllClaims() throws SQLException {
        List<Claim> list=new ArrayList<>();
        String sql="SELECT c.*,u.username,pc.product_name,rp.serial_no FROM claims c "
                 + "JOIN registered_products rp ON c.reg_id=rp.reg_id "
                 + "JOIN product_catalog pc ON rp.catalog_id=pc.catalog_id "
                 + "JOIN users u ON rp.user_id=u.user_id ORDER BY c.submitted_at DESC";
        try(Connection c=DBConnection.getConnection(); Statement st=c.createStatement(); ResultSet rs=st.executeQuery(sql)) {
            while(rs.next()) {
                Claim cl=mapClaim(rs);
                cl.setUsername(rs.getString("username")); cl.setProductName(rs.getString("product_name"));
                cl.setSerialNo(rs.getString("serial_no")); list.add(cl);
            }
        }
        return list;
    }

    public boolean updateClaimStatus(int claimId,String status) throws SQLException {
        try(Connection c=DBConnection.getConnection();
            PreparedStatement ps=c.prepareStatement("UPDATE claims SET status=? WHERE claim_id=?")) {
            ps.setString(1,status); ps.setInt(2,claimId); return ps.executeUpdate()>0;
        }
    }

    public int countPendingClaims() throws SQLException {
        try(Connection c=DBConnection.getConnection(); Statement st=c.createStatement();
            ResultSet rs=st.executeQuery("SELECT COUNT(*) FROM claims WHERE status='pending'"))
        { return rs.next()?rs.getInt(1):0; }
    }

    private Claim mapClaim(ResultSet rs) throws SQLException {
        Claim cl=new Claim();
        cl.setClaimId(rs.getInt("claim_id")); cl.setRegId(rs.getInt("reg_id"));
        cl.setDateOfClaim(rs.getDate("date_of_claim")); cl.setDescription(rs.getString("description"));
        cl.setStatus(rs.getString("status")); cl.setSubmittedAt(rs.getTimestamp("submitted_at"));
        return cl;
    }
}
