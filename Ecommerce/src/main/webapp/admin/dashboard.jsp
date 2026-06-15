<%-- Admin Dashboard --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.User" %>
<%
User admin = (User) session.getAttribute("currentUser");
if (admin == null || !"admin".equals(admin.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome for modern icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/admin.css">
</head>
<body>
    <%@ include file="../navbar.jsp" %>
    
    <div class="admin-layout">
        <jsp:include page="adminSidebar.jsp">
            <jsp:param name="active" value="dashboard" />
        </jsp:include>

        <!-- Main Content Area -->
        <main class="admin-main">
            <div class="d-flex justify-content-between align-items-center mb-5">
                <h2 class="fw-bold text-dark">Dashboard Overview</h2>
                <span class="badge bg-primary rounded-pill px-4 py-2 shadow-sm fs-6"><i class="fas fa-user-shield me-2"></i>Admin Mode</span>
            </div>
            
            <!-- Modern Analytics Cards (UI Placeholders) -->
            <div class="row g-4 mb-5">
                <div class="col-md-4">
                    <div class="admin-card">
                        <div class="card-icon blue"><i class="fas fa-box-open"></i></div>
                        <div class="card-info">
                            <h4>Total Products</h4>
                            <div class="stat-value">124</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="admin-card">
                        <div class="card-icon green"><i class="fas fa-shopping-cart"></i></div>
                        <div class="card-info">
                            <h4>Total Orders</h4>
                            <div class="stat-value">856</div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="admin-card">
                        <div class="card-icon purple"><i class="fas fa-users"></i></div>
                        <div class="card-info">
                            <h4>Total Users</h4>
                            <div class="stat-value">3,492</div>
                        </div>
                    </div>
                </div>
            </div>

            <h3 class="mb-4 text-secondary fs-5 fw-bold">Quick Actions</h3>
            <div class="row g-4 mb-4">
                <div class="col-md-4">
                    <div class="admin-action-card">
                        <div class="action-icon text-primary mb-3"><i class="fas fa-plus-circle fa-2x"></i></div>
                        <h3>Add New Product</h3>
                        <p>Expand your store's inventory by adding new items.</p>
                        <a href="addProduct" class="btn btn-primary rounded-pill w-100 mt-2 btn-gradient-primary">Add Product</a>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="admin-action-card">
                        <div class="action-icon text-warning mb-3"><i class="fas fa-edit fa-2x"></i></div>
                        <h3>Manage Products</h3>
                        <p>Update stock, prices, and product details easily.</p>
                        <a href="manageProducts" class="btn btn-warning text-white rounded-pill w-100 mt-2 btn-gradient-warning">Manage Inventory</a>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="admin-action-card">
                        <div class="action-icon text-info mb-3"><i class="fas fa-clipboard-list fa-2x"></i></div>
                        <h3>View Orders</h3>
                        <p>Track customer purchases and order fulfillment.</p>
                        <a href="viewOrders.jsp" class="btn btn-info text-white rounded-pill w-100 mt-2 btn-gradient-info">View Orders</a>
                    </div>
                </div>
            </div>
        </main>
    </div>
    
    <%@ include file="../footer.jsp" %>
</body>
</html>
