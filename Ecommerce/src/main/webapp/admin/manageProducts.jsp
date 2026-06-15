<%-- Admin Manage Products (Edit/Delete/View) --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.User, java.util.List, com.ecommerce.model.Product" %>
<%
User admin = (User) session.getAttribute("currentUser");
if (admin == null || !"admin".equals(admin.getRole())) {
    response.sendRedirect("../login.jsp");
    return;
}
List<Product> products = (List<Product>) request.getAttribute("adminProducts");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Products - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/admin.css">
</head>
<body>
    <%@ include file="../navbar.jsp" %>
    
    <div class="admin-layout">
        <jsp:include page="adminSidebar.jsp">
            <jsp:param name="active" value="manageProducts" />
        </jsp:include>
        
        <main class="admin-main">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Manage Products (<%= products != null ? products.size() : 0 %>)</h2>
            <a href="addProduct" class="btn btn-primary">+ Add New</a>
        </div>
        
        <% if (products != null && !products.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Image</th>
                            <th>Name</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Stock</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Product p : products) { %>
                            <tr>
                                <td><%= p.getId() %></td>
                                <td><img src="<%= p.getImage() %>" width="50" height="50" class="rounded"></td>
                                <td><%= p.getName() %></td>
                                <td><%= p.getCategory() %></td>
                                <td>$<%= String.format("%.2f", p.getPrice()) %></td>
                                <td><%= p.getStock() %></td>
                                <td>
                                    <a href="editProduct?id=<%= p.getId() %>" class="btn btn-sm btn-warning">Edit</a>
                                    <a href="deleteProduct?id=<%= p.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Delete?')">Delete</a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } else { %>
            <div class="text-center py-5">
                <h4>No products yet</h4>
                <a href="addProduct" class="btn btn-primary">Add First Product</a>
            </div>
        <% } %>
        
        <a href="dashboard.jsp" class="btn btn-secondary mt-3">Back to Dashboard</a>
        </main>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>
