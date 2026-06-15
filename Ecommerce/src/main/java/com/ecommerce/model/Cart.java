package com.ecommerce.model;

import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;

public class Cart implements Serializable {
    private Map<Integer, CartItem> items = new HashMap<>();
    private int userId;
    
    public void addItem(Product product, int quantity) {
        CartItem item = items.get(product.getId());
        if (item == null) {
            item = new CartItem(product, quantity);
            items.put(product.getId(), item);
        } else {
            item.setQuantity(item.getQuantity() + quantity);
        }
    }
    
    // Other methods: remove, update quantity, getTotal, getItems, clear
    public Map<Integer, CartItem> getItems() { return items; }
    public void setItems(Map<Integer, CartItem> items) { this.items = items; }
    public double getTotal() {
        double total = 0;
        for (CartItem item : items.values()) {
            total += item.getSubtotal();
        }
        return total;
    }
    public void removeItem(int productId) { items.remove(productId); }
    public void updateQuantity(int productId, int quantity) {
        CartItem item = items.get(productId);
        if (item != null && quantity > 0) {
            item.setQuantity(quantity);
        } else {
            removeItem(productId);
        }
    }
    public void clear() { items.clear(); }
    public int size() { return items.size(); }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public static class CartItem implements Serializable {
        private Product product;
        private int quantity;
        
        public CartItem(Product product, int quantity) {
            this.product = product;
            this.quantity = quantity;
        }
        
        public Product getProduct() { return product; }
        public void setProduct(Product product) { this.product = product; }
        
        public int getQuantity() { return quantity; }
        public void setQuantity(int quantity) { this.quantity = quantity; }
        
        public double getSubtotal() { return product.getPrice() * quantity; }
    }
}
