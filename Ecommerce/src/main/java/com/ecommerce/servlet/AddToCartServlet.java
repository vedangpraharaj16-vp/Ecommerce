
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

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            response.sendRedirect("login.jsp?from=cart");
            return;
        }
        
        int productId;
        try {
            productId = Integer.parseInt(request.getParameter("id"));
            int qty = request.getParameter("qty") != null ? Integer.parseInt(request.getParameter("qty")) : 1;
            
            cartDAO.addToCart(user.getId(), productId, qty);
            session.setAttribute("cartCount", (session.getAttribute("cartCount") != null ? (Integer)session.getAttribute("cartCount") + qty : qty));
        } catch (NumberFormatException e) {
            response.sendRedirect("products?error=invalid");
            return;
        } catch (SQLException | ClassNotFoundException e) {
            response.sendRedirect("products?error=db");
            return;
        }
        
        response.sendRedirect("cart");
    }
}
