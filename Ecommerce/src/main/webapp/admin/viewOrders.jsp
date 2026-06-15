<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.User,java.util.*,com.ecommerce.dao.OrderDAO" %>
<%
User admin = (User) session.getAttribute("currentUser");
if (admin == null || !"admin".equals(admin.getRole())) {
    response.sendRedirect("../login.jsp");
    return;
}
OrderDAO orderDAO = new OrderDAO();
String pageMessage = "";
String pageError = "";
List<OrderDAO.AdminOrderDTO> orders = new ArrayList();

try {
    orders = orderDAO.getAdminOrders();
} catch (Exception e) {
    pageError = "Error loading orders: " + e.getMessage();
}

if (request.getParameter("orderId") != null) {
    try {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");
        if (orderDAO.updateOrderStatus(orderId, status)) {
            pageMessage = "Status updated successfully!";
        } else {
            pageError = "Update failed";
        }
    } catch (Exception e) {
        pageError = "Update error: " + e.getMessage();
    }
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Orders - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/admin.css">
    <style>
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .nav-links a {
            color: white !important;
        }
        .admin-main {
            padding-top: 80px;
        }
    </style>
</head>
<body>
    <%@ include file="../navbar.jsp" %>
    
    <div class="admin-layout">
        <jsp:include page="adminSidebar.jsp">
            <jsp:param name="active" value="viewOrders" />
        </jsp:include>
        
        <main class="admin-main">
            <div class="mb-4">
                <h2 class="fw-bold mb-2"><i class="fas fa-clipboard-list me-2 text-primary"></i>View Orders</h2>
                <p class="text-muted mb-0">Manage customer orders and update delivery status</p>
            </div>
            
            <% if (!pageMessage.isEmpty()) { %>
                <div class="alert alert-success alert-dismissible fade show border-0">
                    <i class="fas fa-check-circle me-2"></i><%= pageMessage %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            <% if (!pageError.isEmpty()) { %>
                <div class="alert alert-danger alert-dismissible fade show border-0">
                    <i class="fas fa-exclamation-triangle me-2"></i><%= pageError %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            
            <div class="card shadow-sm border-0">
                <div class="card-header py-3 bg-light border-bottom">
                    <h6 class="mb-0 fw-semibold">
                        <i class="fas fa-list-ul me-2"></i>
                        Orders List 
                        <span class="badge bg-primary"><%= orders.size() %></span>
                    </h6>
                </div>
                <div class="card-body p-0">
                    <% if (!orders.isEmpty()) { %>
                        <div class="table-responsive">
                            <table class="table mb-0 table-hover">
                                <thead>
                                    <tr>
                                        <th class="py-3 border-bottom">Order ID</th>
                                        <th class="py-3 border-bottom">Customer</th>
                                        <th class="py-3 border-bottom text-center">Date</th>
                                        <th class="py-3 border-bottom text-end">Total</th>
                                        <th class="py-3 border-bottom">Status</th>
                                        <th class="py-3 border-bottom text-center">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (OrderDAO.AdminOrderDTO o : orders) { 
                                        String badgeClass = "bg-secondary";
                                        if ("Pending".equals(o.status)) badgeClass = "bg-warning text-dark";
                                        else if ("Confirmed".equals(o.status)) badgeClass = "bg-info text-white";
                                        else if ("Shipped".equals(o.status)) badgeClass = "bg-primary text-white";
                                        else if ("Delivered".equals(o.status)) badgeClass = "bg-success text-white";
                                    %>
                                        <tr>
                                            <td class="py-3 fw-semibold">#<%= o.id %></td>
                                            <td class="py-3">
                                                <small class="text-muted d-block mb-1">Customer</small>
                                                <%= o.customerName != null ? o.customerName : "Unknown User" %>
                                            </td>
                                            <td class="py-3 text-center text-muted small">
                                                <%= o.orderDate != null ? o.orderDate.substring(0,10) : "-" %>
                                            </td>
                                            <td class="py-3 text-end fw-bold text-success">
                                                $<%= String.format("%.2f", o.totalAmount) %>
                                            </td>
                                            <td class="py-3">
                                                <span class="badge <%= badgeClass %> px-3 py-1">
                                                    <%= o.status != null ? o.status : "Pending" %>
                                                </span>
                                            </td>
                                            <td class="py-3 text-center">
                                                <div class="btn-group" role="group">
                                                    <form method="POST" style="display: inline-block;">
                                                        <input type="hidden" name="orderId" value="<%= o.id %>">
                                                        <select name="status" onchange="this.form.submit();" class="form-select form-select-sm rounded">
                                                            <option value="Pending" <%= "Pending".equals(o.status) ? "selected" : "" %>>Pending</option>
                                                            <option value="Confirmed" <%= "Confirmed".equals(o.status) ? "selected" : "" %>>Confirmed</option>
                                                            <option value="Shipped" <%= "Shipped".equals(o.status) ? "selected" : "" %>>Shipped</option>
                                                            <option value="Delivered" <%= "Delivered".equals(o.status) ? "selected" : "" %>>Delivered</option>
                                                        </select>
                                                    </form>
                                                    <a href="#" class="btn btn-sm btn-outline-primary ms-1 rounded">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="p-5 text-center">
                            <i class="fas fa-inbox fa-4x text-muted mb-4"></i>
                            <h5 class="text-muted mb-2">No Orders Available</h5>
                            <p class="text-muted mb-4">Orders will appear here when customers place them.</p>
                            <a href="dashboard.jsp" class="btn btn-primary rounded-pill">
                                <i class="fas fa-arrow-left me-2"></i>Return to Dashboard
                            </a>
                        </div>
                    <% } %>
                </div>
            </div>
        </main>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
