package com.ecommerce.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.ecommerce.util.DBConnection;

public class CartDAO {
    
    public boolean addToCart(int userId, int productId, int quantity) throws SQLException, ClassNotFoundException {
        String sql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, ?) " +
                     "ON DUPLICATE KEY UPDATE quantity = quantity + ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            pstmt.setInt(3, quantity);
            pstmt.setInt(4, quantity);
            return pstmt.executeUpdate() > 0;
        }
    }
    
    public List<CartDAO.CartItem> getCartItems(int userId) throws SQLException, ClassNotFoundException {
        List<CartItem> items = new ArrayList<>();
        String sql = "SELECT c.*, p.name, p.price, p.image FROM cart c " +
                     "JOIN products p ON c.product_id = p.id WHERE c.user_id = ? ORDER BY c.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    CartItem item = new CartItem();
                    item.setId(rs.getInt("id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setProductName(rs.getString("name"));
                    item.setPrice(rs.getDouble("price"));
                    item.setImage(rs.getString("image"));
                    items.add(item);
                }
            }
        }
        return items;
    }
    
    public boolean updateCartQuantity(int userId, int productId, int quantity) throws SQLException, ClassNotFoundException {
        String sql = "UPDATE cart SET quantity = ? WHERE user_id = ? AND product_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, quantity);
            pstmt.setInt(2, userId);
            pstmt.setInt(3, productId);
            return pstmt.executeUpdate() > 0;
        }
    }
    
    public boolean removeFromCart(int userId, int productId) throws SQLException, ClassNotFoundException {
        String sql = "DELETE FROM cart WHERE user_id = ? AND product_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, productId);
            return pstmt.executeUpdate() > 0;
        }
    }
    
    public boolean clearCart(int userId) throws SQLException, ClassNotFoundException {
        String sql = "DELETE FROM cart WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            return pstmt.executeUpdate() > 0;
        }
    }
    
    public static class CartItem {
        private int id;
        private int productId;
        private int quantity;
        private String productName;
        private double price;
        private String image;
        
        // Getters/Setters
        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        public int getProductId() { return productId; }
        public void setProductId(int productId) { this.productId = productId; }
        public int getQuantity() { return quantity; }
        public void setQuantity(int quantity) { this.quantity = quantity; }
        public String getProductName() { return productName; }
        public void setProductName(String productName) { this.productName = productName; }
        public double getPrice() { return price; }
        public void setPrice(double price) { this.price = price; }
        public String getImage() { return image; }
        public void setImage(String image) { this.image = image; }
        public double getSubtotal() { return price * quantity; }
    }
}
