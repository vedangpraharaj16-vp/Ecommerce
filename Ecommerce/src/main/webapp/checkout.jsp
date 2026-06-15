<%-- Checkout Page --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.User" %>
<%
if (session.getAttribute("currentUser") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - E-Commerce</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container" style="margin-top: 120px; min-height: 60vh;">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="bg-white p-4 p-md-5 rounded-4 shadow-sm mb-5">
                    <h2 class="fw-bold mb-4 text-dark"><i class="fas fa-lock text-success me-2"></i> Secure Checkout</h2>
                    
                    <form action="checkout" method="post">
                        <h4 class="mb-3 text-secondary border-bottom pb-2">Shipping Information</h4>
                        <div class="row g-3 mb-4">
                            <div class="col-md-12">
                                <label class="form-label fw-semibold">Full Name</label>
                                <input type="text" name="fullName" class="form-control" value="<%= currentUser.getName() %>" required>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label fw-semibold">Address</label>
                                <input type="text" name="address" class="form-control" required placeholder="123 Main St">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">City</label>
                                <input type="text" name="city" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Zip Code</label>
                                <input type="text" name="zip" class="form-control" required>
                            </div>
                        </div>
                        
                        <h4 class="mb-3 text-secondary border-bottom pb-2">Payment Details</h4>
                        <div class="row g-3 mb-5">
                            <div class="col-md-12">
                                <label class="form-label fw-semibold">Name on Card</label>
                                <input type="text" name="cardName" class="form-control" required>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label fw-semibold">Card Number</label>
                                <input type="text" class="form-control" placeholder="XXXX-XXXX-XXXX-XXXX" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Expiry Date</label>
                                <input type="text" class="form-control" placeholder="MM/YY" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">CVV</label>
                                <input type="text" class="form-control" placeholder="123" required>
                            </div>
                        </div>
                        
                        <div class="d-grid gap-3">
                            <button type="submit" class="btn btn-success btn-lg rounded-pill fw-bold shadow-sm">Place Order <i class="fas fa-check-circle ms-2"></i></button>
                            <a href="cart" class="btn btn-light rounded-pill fw-semibold border">Return to Cart</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>