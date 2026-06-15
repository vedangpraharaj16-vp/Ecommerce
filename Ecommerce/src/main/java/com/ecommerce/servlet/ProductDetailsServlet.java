package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.SQLException;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/productDetails")
public class ProductDetailsServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("products");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Product product = productDAO.getProductById(id);
            if (product != null) {
                request.setAttribute("product", product);
                request.getRequestDispatcher("productDetails.jsp").forward(request, response);
            } else {
                response.sendRedirect("products"); // Product not found
            }
        } catch (NumberFormatException | SQLException | ClassNotFoundException e) {
            response.sendRedirect("products");
        }
    }
}