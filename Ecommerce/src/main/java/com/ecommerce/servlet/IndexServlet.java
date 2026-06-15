package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/index")
public class IndexServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Featured: latest 6 admin-added products
            List<Product> products = productDAO.getAllProducts();
            request.setAttribute("featuredProducts", products.subList(0, Math.min(6, products.size())));
            request.getRequestDispatcher("index.jsp").forward(request, response);
        } catch (SQLException | ClassNotFoundException | IndexOutOfBoundsException e) {
            // Fallback empty or sample if no products
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}
