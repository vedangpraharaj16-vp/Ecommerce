package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.SQLException;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import com.ecommerce.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/addProduct")
public class AddProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(((User) session.getAttribute("currentUser")).getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        try {
            Product product = new Product();
            product.setName(request.getParameter("name"));
            product.setCategory(request.getParameter("category"));
            product.setPrice(Double.parseDouble(request.getParameter("price").trim()));
            product.setStock(Integer.parseInt(request.getParameter("stock").trim()));
            product.setImage(request.getParameter("image"));
            product.setDescription(request.getParameter("description"));
            
            boolean success = productDAO.addProduct(product);
            if (success) {
                request.setAttribute("message", "Product added successfully!");
            } else {
                request.setAttribute("error", "Error adding product.");
            }
        } catch (SQLException | ClassNotFoundException | NumberFormatException e) {
            request.setAttribute("error", "Invalid data: " + e.getMessage());
        }
        request.getRequestDispatcher("addProduct.jsp").forward(request, response);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(((User) session.getAttribute("currentUser")).getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }
        request.getRequestDispatcher("addProduct.jsp").forward(request, response);
    }
}
