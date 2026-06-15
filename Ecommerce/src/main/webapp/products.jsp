<%-- Products Page --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.ecommerce.model.Product" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - E-Commerce</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container">
        <% 
        String currentCategory = (String) request.getAttribute("currentCategory");
        if (currentCategory == null) currentCategory = "All";
        %>
        <h2 class="text-center mb-4 mt-5"><%= currentCategory %> Products</h2>
        
        <%-- Category Filter Buttons --%>
        <div class="d-flex justify-content-center flex-wrap mb-4 gap-2">
            <a href="products" class="btn <%= "All".equals(currentCategory) ? "btn-primary" : "btn-outline-primary" %>">All</a>
            <%
            List<String> categories = (List<String>) request.getAttribute("categories");
            if (categories != null) {
                for (String cat : categories) {
            %>
                    <a href="products?category=<%= java.net.URLEncoder.encode(cat, "UTF-8") %>" 
                       class="btn <%= cat.equals(currentCategory) ? "btn-primary" : "btn-outline-primary" %>"><%= cat %></a>
            <%
                }
            }
            %>
        </div>
        
        <% 
        List<Product> products = (List<Product>) request.getAttribute("products");
        if (products == null || products.isEmpty()) {
        %>
            <p class="text-center">No products available. <a href="admin/addProduct.jsp">Admin: Add products</a></p>
        <% } else { %>
            <div class="product-grid">
                <% for (Product p : products) { %>
                    <div class="product-card">
                        <div class="product-image">
                            <img src="<%= p.getImage() %>" alt="<%= p.getName() %>">
                        </div>
                        <div class="product-info">
                            <h3 class="product-title"><%= p.getName() %></h3>
                            <p class="product-category"><%= p.getCategory() %></p>
                            <div class="price">$<%= String.format("%.2f", p.getPrice()) %></div>
                            <div>
                                <a href="productDetails?id=<%= p.getId() %>" class="btn me-2">View Details</a>
                                <a href="addToCart?id=<%= p.getId() %>&qty=1" class="btn btn-success">Add to Cart</a>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } %>
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>
