<%-- Cart Page --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cart - E-Commerce</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container" style="margin-top: 120px; min-height: 60vh;">
        <h2 class="mb-4 fw-bold text-dark">Your Shopping Cart</h2>
        
        <div class="bg-white p-4 rounded-4 shadow-sm mb-5">
            <div class="table-responsive">
                <table class="table align-middle text-center mb-0">
                    <thead class="table-light">
                        <tr>
                            <th class="text-start">Product</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Subtotal</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% 
                    java.util.List cartItems = (java.util.List)request.getAttribute("cartItems");
                    double total = request.getAttribute("total") != null ? (Double)request.getAttribute("total") : 0;
                    if (cartItems != null && !cartItems.isEmpty()) {
                        for (Object itemObj : cartItems) {
                    %>
                        <tr>
                            <td class="text-start">
                                <div class="d-flex align-items-center">
                                    <img src="<%= ((com.ecommerce.dao.CartDAO.CartItem)itemObj).getImage() %>" width="60" height="60" class="rounded shadow-sm me-3" style="object-fit: contain; padding: 5px; border: 1px solid #eee;"> 
                                    <span class="fw-semibold text-dark"><%= ((com.ecommerce.dao.CartDAO.CartItem)itemObj).getProductName() %></span>
                                </div>
                            </td>
                            <td class="text-muted fw-medium">$<%= String.format("%.2f", ((com.ecommerce.dao.CartDAO.CartItem)itemObj).getPrice()) %></td>
                            <td>
                                <form action="updateCart" method="post" class="d-inline-flex align-items-center bg-light rounded-pill px-2 py-1 border">
                                    <input type="hidden" name="productId" value="<%= ((com.ecommerce.dao.CartDAO.CartItem)itemObj).getProductId() %>">
                                    <button type="submit" name="action" value="-" class="btn btn-sm text-secondary fw-bold border-0 px-2">-</button>
                                    <input type="number" name="qty" value="<%= ((com.ecommerce.dao.CartDAO.CartItem)itemObj).getQuantity() %>" min="1" class="form-control form-control-sm border-0 bg-transparent text-center p-0" style="width: 40px; box-shadow: none;">
                                    <button type="submit" name="action" value="+" class="btn btn-sm text-secondary fw-bold border-0 px-2">+</button>
                                </form>
                            </td>
                            <td class="fw-bold" style="color: #27ae60;">$<%= String.format("%.2f", ((com.ecommerce.dao.CartDAO.CartItem)itemObj).getSubtotal()) %></td>
                            <td><a href="removeCart?id=<%= ((com.ecommerce.dao.CartDAO.CartItem)itemObj).getProductId() %>" class="btn btn-outline-danger btn-sm rounded-pill px-3" onclick="return confirm('Remove this item from cart?')"><i class="fas fa-trash-alt me-1"></i> Remove</a></td>
                        </tr>
                    <% 
                        }
                    } else {
                    %>
                        <tr>
                            <td colspan="5" class="text-center py-5 text-muted">
                                <i class="fas fa-shopping-cart fa-3x mb-3 opacity-50"></i><br>
                                <h5 class="fw-semibold">Your cart is empty</h5>
                                <p>Looks like you haven't added anything yet.</p>
                                <a href="products" class="btn btn-primary rounded-pill mt-2 px-4 shadow-sm">Start Shopping</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <% if (cartItems != null && !cartItems.isEmpty()) { %>
        <div class="d-flex justify-content-between align-items-center mt-4 pt-4 border-top flex-wrap gap-3">
            <a href="products" class="text-decoration-none fw-bold text-secondary">&larr; Continue Shopping</a>
            <div class="text-end">
                <h3 class="fw-bold mb-3">Total: <span style="color: #27ae60;">$<%= String.format("%.2f", total) %></span></h3>
                <a href="checkout.jsp" class="btn btn-success btn-lg rounded-pill px-5 shadow-sm">Proceed to Checkout <i class="fas fa-arrow-right ms-2"></i></a>
            </div>
        </div>
        <% } %>
        </div>
    </div>
    
    <%@ include file="footer.jsp" %>
    
    <script>
        function updateQty(id, change) {
            // AJAX update quantity
        }
    </script>
</body>
</html>
