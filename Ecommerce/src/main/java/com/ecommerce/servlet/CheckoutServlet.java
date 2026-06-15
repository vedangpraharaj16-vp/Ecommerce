package com.ecommerce.servlet;

import java.io.IOException;
import java.util.List;

import com.ecommerce.dao.CartDAO;
import com.ecommerce.dao.OrderDAO;
import com.ecommerce.model.Order;
import com.ecommerce.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            // Calculate the total and save the order to the database
            List<CartDAO.CartItem> items = cartDAO.getCartItems(user.getId());
            double total = items.stream().mapToDouble(CartDAO.CartItem::getSubtotal).sum();
            
            Order order = new Order();
            order.setUserId(user.getId());
            order.setTotalAmount(total);
            
            OrderDAO orderDAO = new OrderDAO();
            orderDAO.placeOrder(order, items); // This will save the order, items, and clear the cart
            
            // Reset cart count in the session
            session.setAttribute("cartCount", 0);
            
            // Properly redirect to the orders screen
            session.setAttribute("message", "Order placed successfully!");
            response.sendRedirect("orders.jsp");
            
        } catch (Exception e) {
            e.printStackTrace(); // Prints the exact database error in your Eclipse Console if it fails
            response.sendRedirect("cart?error=checkout_failed");
        }
    }
}