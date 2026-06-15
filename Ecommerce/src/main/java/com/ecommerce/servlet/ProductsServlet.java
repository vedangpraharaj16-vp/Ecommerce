package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;
import java.util.stream.Collectors;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/products")
public class ProductsServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Fetch all products from the database
            List<Product> allProducts = productDAO.getAllProducts();
            
            // Extract unique categories for the filter buttons (case-insensitive)
            List<String> categories = new ArrayList<>(allProducts.stream()
                .map(Product::getCategory)
                .filter(c -> c != null && !c.trim().isEmpty())
                .map(String::trim)
                .collect(Collectors.toCollection(() -> new TreeSet<>(String.CASE_INSENSITIVE_ORDER))));
            
            // Check if the user clicked a specific category filter
            String categoryFilter = request.getParameter("category");
            List<Product> displayProducts = allProducts;
            
            if (categoryFilter != null && !categoryFilter.isEmpty() && !categoryFilter.equals("All")) {
                displayProducts = allProducts.stream()
                    .filter(p -> p.getCategory() != null && categoryFilter.equalsIgnoreCase(p.getCategory().trim()))
                    .collect(Collectors.toList());
            }
            
            request.setAttribute("products", displayProducts);
            request.setAttribute("categories", categories);
            request.setAttribute("currentCategory", categoryFilter == null ? "All" : categoryFilter);
            
            request.getRequestDispatcher("products.jsp").forward(request, response);
            
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}