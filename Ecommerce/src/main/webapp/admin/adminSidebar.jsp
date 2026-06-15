<%-- Reusable Admin Sidebar Component --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String activePage = request.getParameter("active"); %>
<!-- Fixed Left Sidebar -->
<aside class="admin-sidebar">
    <ul class="sidebar-menu">
        <li class="<%= "dashboard".equals(activePage) ? "active" : "" %>"><a href="dashboard.jsp"><i class="fas fa-home"></i> Dashboard</a></li>
        <li class="<%= "manageProducts".equals(activePage) ? "active" : "" %>"><a href="manageProducts"><i class="fas fa-box"></i> Manage Products</a></li>
        <li class="<%= "addProduct".equals(activePage) ? "active" : "" %>"><a href="addProduct"><i class="fas fa-plus-circle"></i> Add Product</a></li>
        <li class="<%= "viewOrders".equals(activePage) ? "active" : "" %>"><a href="viewOrders.jsp"><i class="fas fa-shopping-cart"></i> View Orders</a></li>
        <li class="mt-4"><a href="../index"><i class="fas fa-store"></i> Storefront</a></li>
    </ul>
</aside>