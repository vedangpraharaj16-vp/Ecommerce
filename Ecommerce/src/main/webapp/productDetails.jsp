<%-- Product Details Page --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.Product" %>
<%
Product product = (Product) request.getAttribute("product");
if (product == null) {
    response.sendRedirect("products?error=notfound");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= product.getName() %> - E-Commerce</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container" style="margin-top: 120px; min-height: 60vh;">
        <div class="row align-items-center bg-white p-4 p-md-5 rounded-4 shadow-sm">
            <!-- Product Image -->
            <div class="col-md-6 mb-4 mb-md-0 text-center">
                <img src="<%= product.getImage() %>" alt="<%= product.getName() %>" class="img-fluid rounded" style="max-height: 450px; object-fit: contain;">
            </div>
            
            <!-- Product Info -->
            <div class="col-md-6">
                <span class="badge bg-secondary mb-2 px-3 py-2 text-uppercase letter-spacing-1"><%= product.getCategory() %></span>
                <h1 class="mb-3 fw-bold text-dark"><%= product.getName() %></h1>
                <h2 class="mb-4 fw-bold" style="color: #27ae60;">$<%= String.format("%.2f", product.getPrice()) %></h2>
                
                <h5 class="text-muted mb-2 fw-semibold">Description</h5>
                <p class="lead mb-4 text-secondary fs-6"><%= product.getDescription() != null && !product.getDescription().trim().isEmpty() ? product.getDescription() : "No detailed description available for this product." %></p>
                
                <div class="mb-4">
                    <% if (product.getStock() > 0) { %>
                        <span class="badge bg-success bg-opacity-10 text-success border border-success px-3 py-2 fs-6 rounded-pill">In Stock: <%= product.getStock() %> items remaining</span>
                    <% } else { %>
                        <span class="badge bg-danger bg-opacity-10 text-danger border border-danger px-3 py-2 fs-6 rounded-pill">Out of Stock</span>
                    <% } %>
                </div>
                
                <% if (product.getStock() > 0) { %>
                    <form action="addToCart" method="get" class="d-flex align-items-center gap-3 mt-4">
                        <input type="hidden" name="id" value="<%= product.getId() %>">
                        <div class="input-group shadow-sm" style="width: 140px; border-radius: 25px; overflow: hidden;">
                            <span class="input-group-text bg-light border-0">Qty</span>
                            <input type="number" name="qty" class="form-control text-center border-0 bg-light" value="1" min="1" max="<%= product.getStock() %>">
                        </div>
                        <button type="submit" class="btn btn-success btn-lg px-4 shadow-sm" style="border-radius: 25px;">Add to Cart <i class="fas fa-shopping-cart ms-2"></i></button>
                    </form>
                <% } else { %>
                    <button class="btn btn-secondary btn-lg px-5 shadow-sm mt-2" style="border-radius: 25px;" disabled>Out of Stock</button>
                <% } %>
            </div>
        </div>
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>