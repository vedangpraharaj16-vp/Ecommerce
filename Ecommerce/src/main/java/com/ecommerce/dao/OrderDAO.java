package com.ecommerce.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.ecommerce.model.Order;
import com.ecommerce.util.DBConnection;

public class OrderDAO {
    
    public boolean placeOrder(Order order, List<CartDAO.CartItem> cartItems) throws SQLException, ClassNotFoundException {
        String orderSql = "INSERT INTO orders (user_id, total_amount) VALUES (?, ?)";
        String itemSql = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        String clearCartSql = "DELETE FROM cart WHERE user_id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            PreparedStatement pstmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            pstmt.setInt(1, order.getUserId());
            pstmt.setDouble(2, order.getTotalAmount());
            pstmt.executeUpdate();
            
            ResultSet rs = pstmt.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }
            rs.close();
            pstmt.close();
            
            // Insert order_items
            if (cartItems != null && !cartItems.isEmpty()) {
                PreparedStatement itemPstmt = conn.prepareStatement(itemSql);
                for (CartDAO.CartItem item : cartItems) {
                    itemPstmt.setInt(1, orderId);
                    itemPstmt.setInt(2, item.getProductId());
                    itemPstmt.setInt(3, item.getQuantity());
                    itemPstmt.setDouble(4, item.getPrice());
                    itemPstmt.addBatch();
                }
                itemPstmt.executeBatch();
                itemPstmt.close();
            }
            
            // Clear cart within the same transaction to avoid connection closure bugs
            PreparedStatement clearPstmt = conn.prepareStatement(clearCartSql);
            clearPstmt.setInt(1, order.getUserId());
            clearPstmt.executeUpdate();
            clearPstmt.close();
            
            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) conn.setAutoCommit(true);
            DBConnection.closeConnection(conn, null, null);
        }
    }
    
    public List<Order> getUserOrders(int userId) throws SQLException, ClassNotFoundException {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, GROUP_CONCAT(CONCAT(p.name, ' (x', oi.quantity, ')') SEPARATOR ', ') as products " +
                     "FROM orders o " +
                     "LEFT JOIN order_items oi ON o.id = oi.order_id " +
                     "LEFT JOIN products p ON oi.product_id = p.id " +
                     "WHERE o.user_id = ? GROUP BY o.id ORDER BY o.order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setTotalAmount(rs.getDouble("total_amount"));
                    o.setStatus(rs.getString("status"));
                    o.setProductsInfo(rs.getString("products"));
                    orders.add(o);
                }
            }
        }
        return orders;
    }
    
    public List<Order> getAllOrders() throws SQLException, ClassNotFoundException {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setStatus(rs.getString("status"));
                orders.add(o);
            }
        }
        return orders;
    }
    
    public static class AdminOrderDTO {
        public int id;
        public String customerName;
        public String orderDate;
        public double totalAmount;
        public String status;
        
        public AdminOrderDTO(int id, String customerName, String orderDate, double totalAmount, String status) {
            this.id = id;
            this.customerName = customerName;
            this.orderDate = orderDate;
            this.totalAmount = totalAmount;
            this.status = status;
        }
    }
    
    public List<AdminOrderDTO> getAdminOrders() throws SQLException, ClassNotFoundException {
        List<AdminOrderDTO> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.name as customerName FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.id ORDER BY o.order_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                AdminOrderDTO o = new AdminOrderDTO(
                    rs.getInt("id"),
                    rs.getString("customerName"),
                    rs.getString("order_date"),
                    rs.getDouble("total_amount"),
                    rs.getString("status")
                );
                orders.add(o);
            }
        }
        return orders;
    }
    
    public boolean updateOrderStatus(int orderId, String status) throws SQLException, ClassNotFoundException {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setInt(2, orderId);
            return pstmt.executeUpdate() > 0;
        }
    }
}
