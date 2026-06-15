<%-- Reusable Navbar --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.User" %>
<%
User currentUser = (User) session.getAttribute("currentUser");
int cartCount = 0; // Get from session or DB
if (session.getAttribute("cartCount") != null) {
    cartCount = (Integer) session.getAttribute("cartCount");
}
%>

<nav class="navbar">
    <div class="nav-container container d-flex justify-content-between align-items-center py-2">
        <div class="logo">
            <h2 class="mb-0"><a href="index" style="color: white; text-decoration: none;">Webstore</a></h2>
        </div>
        
        <div class="search-box">
            <form action="search" method="get" class="mb-0">
                <input type="text" name="q" placeholder="Search products..." class="form-control" style="min-width: 250px;">
            </form>
        </div>
        
        <ul class="nav-links d-flex align-items-center mb-0" style="list-style: none; gap: 20px; padding: 0;">
            <li><a href="index">Home</a></li>
            <li><a href="products">Products</a></li>
            <% if (currentUser != null) { %>
                <li><a href="cart">Cart</a></li>
                <% if ("admin".equals(currentUser.getRole())) { %>
                    <li><a href="admin/dashboard.jsp">Admin</a></li>
                <% } else { %>
                    <li><a href="orders.jsp">Orders</a></li>
                <% } %>
                <li><a href="logout">Logout (<%= currentUser.getName() %>)</a></li>
            <% } else { %>
                <li><a href="login.jsp">Login</a></li>
                <li><a href="register.jsp">Register</a></li>
            <% } %>
        </ul>
    </div>
</nav>
