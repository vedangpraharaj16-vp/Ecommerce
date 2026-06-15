<%-- Admin Add Product --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.User" %>
<%
User admin = (User) session.getAttribute("currentUser");
if (admin == null || !"admin".equals(admin.getRole())) {
    response.sendRedirect("../login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Product - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/admin.css">
</head>
<body>
    <%@ include file="../navbar.jsp" %>
    
    <div class="admin-layout">
        <jsp:include page="adminSidebar.jsp">
            <jsp:param name="active" value="addProduct" />
        </jsp:include>
        
        <main class="admin-main">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="form-container">
                    <h2>Add New Product</h2>
                    
                    <% if (request.getAttribute("message") != null) { %>
                        <div class="alert alert-success"><%= request.getAttribute("message") %></div>
                    <% } %>
                    <% if (request.getAttribute("error") != null) { %>
                        <div class="alert alert-error"><%= request.getAttribute("error") %></div>
                    <% } %>
                    
                    <form action="addProduct" method="post">
                        <div class="row">
                            <div class="col-md-6 form-group">
                                <label for="name">Product Name</label>
                                <input type="text" id="name" name="name" class="form-control" required>
                            </div>
                            <div class="col-md-6 form-group">
                                <label for="category">Category</label>
                                <input type="text" id="category" name="category" class="form-control" required>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="price">Price</label>
                            <input type="number" id="price" name="price" step="0.01" class="form-control" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="stock">Stock</label>
                            <input type="number" id="stock" name="stock" class="form-control" required min="0">
                        </div>
                        
                        <div class="form-group">
                            <label for="image">Image URL</label>
                            <input type="url" id="image" name="image" class="form-control" placeholder="https://example.com/image.jpg">
                        </div>
                        
                        <div class="form-group">
                            <label for="description">Description</label>
                            <textarea id="description" name="description" class="form-control" rows="4"></textarea>
                        </div>
                        
                        <button type="submit" class="btn w-100">Add Product</button>
                    </form>
                    
                    <a href="dashboard.jsp" class="btn btn-secondary mt-3">Back to Dashboard</a>
                </div>
            </div>
        </div>
        </main>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>
