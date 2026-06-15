<%-- Search Results --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%@ include file="navbar.jsp" %>
    
    <div class="container mt-5">
        <h2>Search Results for "<%= request.getParameter("q") %>"</h2>
        <%@ include file="products.jsp" %> <!-- Reuse products display with search filter via servlet -->
    </div>
    
    <%@ include file="footer.jsp" %>
</body>
</html>
