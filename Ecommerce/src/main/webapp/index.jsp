<%-- Home Page --%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Commerce - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <section class="hero">
        <div class="container">
            <h1>Welcome to E-Commerce</h1>
            <p>Discover amazing products at great prices</p>
            <a href="products" class="btn btn-lg">Shop Now</a>
        </div>
    </section>
    
    <section class="container">
        <h2 class="text-center mb-5">Featured Products</h2>
        <div class="product-grid">
            <%
            java.util.List<com.ecommerce.model.Product> featuredProducts = (java.util.List)request.getAttribute("featuredProducts");
            if (featuredProducts != null && !featuredProducts.isEmpty()) {
                for (com.ecommerce.model.Product p : featuredProducts) {
            %>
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
                                <a href="addToCart?id=<%= p.getId() %>" class="btn btn-success">Add to Cart</a>
                            </div>
                        </div>
                    </div>
            <% 
                }
            } else {
            %>
                <p class="text-center col-12">No products yet. <a href="admin/dashboard.jsp">Admin: Add products first</a></p>
            <% } %>
        </div>
    </section>
    
    <%@ include file="footer.jsp" %>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
