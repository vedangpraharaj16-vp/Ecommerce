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

@WebServlet("/admin/editProduct")
public class EditProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(((User) session.getAttribute("currentUser")).getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Product product = productDAO.getProductById(id);
            if (product != null) {
                request.setAttribute("product", product);
                request.getRequestDispatcher("editProduct.jsp").forward(request, response);
                return;
            }
        } catch (SQLException | ClassNotFoundException | NumberFormatException e) {
            e.printStackTrace();
        }
        response.sendRedirect("manageProducts");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(((User) session.getAttribute("currentUser")).getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        try {
            Product product = new Product();
            product.setId(Integer.parseInt(request.getParameter("id")));
            product.setName(request.getParameter("name"));
            product.setCategory(request.getParameter("category"));
            product.setPrice(Double.parseDouble(request.getParameter("price").trim()));
            product.setStock(Integer.parseInt(request.getParameter("stock").trim()));
            product.setImage(request.getParameter("image"));
            product.setDescription(request.getParameter("description"));
            
            productDAO.updateProduct(product);
        } catch (SQLException | ClassNotFoundException | NumberFormatException e) {
            e.printStackTrace();
        }
        
        response.sendRedirect("manageProducts");
    }
}