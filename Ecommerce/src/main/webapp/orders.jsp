<%-- User Orders --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.User" %>
<%@ page import="com.ecommerce.model.Order" %>
<%@ page import="com.ecommerce.dao.OrderDAO" %>
<%@ page import="java.util.List" %>
<%
User loggedInUser = (User) session.getAttribute("currentUser");
if (loggedInUser == null) {
    response.sendRedirect("login.jsp");
    return;
}
List<Order> userOrders = null;
try {
    userOrders = new OrderDAO().getUserOrders(loggedInUser.getId());
} catch (Exception e) {
    e.printStackTrace();
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container" style="margin-top: 120px; min-height: 60vh;">
        <h2>My Orders</h2>
        
        <% 
        String msg = (String) session.getAttribute("message");
        if (msg != null) { 
            session.removeAttribute("message"); // Clear message so it doesn't show on refresh
        %>
            <div class="alert alert-success shadow-sm rounded my-4 fw-bold">
                <i class="fas fa-check-circle me-2"></i> <%= msg %>
            </div>
        <% } %>
        
        <% if (userOrders != null && !userOrders.isEmpty()) { %>
            <div class="table-responsive bg-white p-4 rounded-4 shadow-sm mt-4">
                <table class="table align-middle text-center">
                    <thead class="table-light">
                        <tr>
                            <th class="text-start">Order ID</th>
                            <th>Products</th>
                            <th>Total Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Order o : userOrders) { %>
                            <tr>
                                <td class="text-start fw-bold text-secondary">#<%= o.getId() %></td>
                                <td class="text-muted small"><%= o.getProductsInfo() != null ? o.getProductsInfo() : "N/A" %></td>
                                <td class="fw-bold" style="color: #27ae60;">$<%= String.format("%.2f", o.getTotalAmount()) %></td>
                                <td>
                                    <span class="badge <%= "Delivered".equalsIgnoreCase(o.getStatus()) ? "bg-success" : ("Shipped".equalsIgnoreCase(o.getStatus()) ? "bg-primary" : "bg-warning text-dark") %> px-3 py-2 rounded-pill shadow-sm">
                                        <%= o.getStatus() != null ? o.getStatus() : "Pending" %>
                                    </span>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } else { %>
            <div class="text-center py-5">
                <i class="fas fa-box-open fa-3x text-muted mb-3 opacity-50"></i>
                <h5 class="fw-semibold text-muted">No orders yet.</h5>
                <a href="products" class="btn btn-primary rounded-pill mt-3 px-4 shadow-sm">Shop now</a>
            </div>
        <% } %>
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>
