package com.abc.dao;

import com.abc.model.ProductCatalog;
import com.abc.model.RegisteredProduct;
import com.abc.util.DBConnection;
import java.sql.*;
import java.sql.Date;
import java.util.*;

public class ProductDAO {

    public List<ProductCatalog> getProductCatalog() throws SQLException {
        return searchProductCatalog(null, null);
    }

    /**
     * Search and filter product catalog by keyword and/or category.
     * Used by the admin products page search bar.
     */
    public List<ProductCatalog> searchProductCatalog(String keyword, String category)
            throws SQLException {
        List<ProductCatalog> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT * FROM product_catalog WHERE 1=1");
        if (keyword != null && !keyword.trim().isEmpty())
            sql.append(" AND (product_name LIKE ? OR model LIKE ? OR description LIKE ?)");
        if (category != null && !category.trim().isEmpty())
            sql.append(" AND category = ?");
        sql.append(" ORDER BY category, product_name");

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql.toString())) {
            int idx = 1;
            if (keyword != null && !keyword.trim().isEmpty()) {
                String kw = "%" + keyword.trim() + "%";
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
                ps.setString(idx++, kw);
            }
            if (category != null && !category.trim().isEmpty())
                ps.setString(idx, category.trim());
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapCat(rs));
        }
        return list;
    }

    public boolean addProductToCatalog(ProductCatalog p) throws SQLException {
        String sql = "INSERT INTO product_catalog(product_name,model,category,description) VALUES(?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getProductName()); ps.setString(2, p.getModel());
            ps.setString(3, p.getCategory());    ps.setString(4, p.getDescription());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean registerProduct(int userId, int catalogId,
                                   String serialNo, Date purchaseDate) throws SQLException {
        String sql = "INSERT INTO registered_products(user_id,catalog_id,serial_no,purchase_date) VALUES(?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId); ps.setInt(2, catalogId);
            ps.setString(3, serialNo); ps.setDate(4, purchaseDate);
            return ps.executeUpdate() > 0;
        }
    }

    public List<RegisteredProduct> getProductsByUser(int userId) throws SQLException {
        List<RegisteredProduct> list = new ArrayList<>();
        String sql = "SELECT rp.*,pc.product_name FROM registered_products rp "
                   + "JOIN product_catalog pc ON rp.catalog_id=pc.catalog_id "
                   + "WHERE rp.user_id=? ORDER BY rp.registered_at DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapReg(rs));
        }
        return list;
    }

    public RegisteredProduct getProductById(int regId) throws SQLException {
        String sql = "SELECT rp.*,pc.product_name FROM registered_products rp "
                   + "JOIN product_catalog pc ON rp.catalog_id=pc.catalog_id "
                   + "WHERE rp.reg_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, regId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapReg(rs);
        }
        return null;
    }

    public int countRegisteredProducts() throws SQLException {
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM registered_products"))
        { return rs.next() ? rs.getInt(1) : 0; }
    }

    /** Count devices where 3 claims have already been filed (claim limit reached). */
    public int countDevicesAtClaimLimit() throws SQLException {
        String sql = "SELECT COUNT(*) FROM registered_products rp "
                   + "WHERE (SELECT COUNT(*) FROM claims WHERE reg_id=rp.reg_id) >= 3";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql))
        { return rs.next() ? rs.getInt(1) : 0; }
    }

    private ProductCatalog mapCat(ResultSet rs) throws SQLException {
        ProductCatalog p = new ProductCatalog();
        p.setCatalogId(rs.getInt("catalog_id")); p.setProductName(rs.getString("product_name"));
        p.setModel(rs.getString("model")); p.setCategory(rs.getString("category"));
        p.setDescription(rs.getString("description")); return p;
    }

    private RegisteredProduct mapReg(ResultSet rs) throws SQLException {
        RegisteredProduct rp = new RegisteredProduct();
        rp.setRegId(rs.getInt("reg_id")); rp.setUserId(rs.getInt("user_id"));
        rp.setCatalogId(rs.getInt("catalog_id")); rp.setProductName(rs.getString("product_name"));
        rp.setSerialNo(rs.getString("serial_no")); rp.setPurchaseDate(rs.getDate("purchase_date"));
        rp.setRegisteredAt(rs.getTimestamp("registered_at")); return rp;
    }
}
