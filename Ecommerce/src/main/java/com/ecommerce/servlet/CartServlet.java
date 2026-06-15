package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.SQLException;

import com.ecommerce.dao.CartDAO;
import com.ecommerce.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            var cartItems = cartDAO.getCartItems(user.getId());
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("total", calculateTotal(cartItems));
        } catch (SQLException | ClassNotFoundException e) {
            request.setAttribute("error", "Error loading cart");
        }
        
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
    
    private double calculateTotal(java.util.List<CartDAO.CartItem> items) {
        double total = 0;
        for (var item : items) {
            total += item.getSubtotal();
        }
        return total;
    }
}
