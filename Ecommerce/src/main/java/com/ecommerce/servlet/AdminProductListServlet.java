package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import com.ecommerce.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/manageProducts")
public class AdminProductListServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(((User) session.getAttribute("currentUser")).getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        try {
            List<Product> products = productDAO.getAllProducts();
            request.setAttribute("adminProducts", products);
        } catch (SQLException | ClassNotFoundException e) {
            request.setAttribute("error", "Error loading products");
        }
        
        request.getRequestDispatcher("manageProducts.jsp").forward(request, response);
    }
}
