<%-- 
    Document   : add_customer_outcome
    Created on : Apr 14, 2026, 6:25:49 PM
    Author     : mmako
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Customer Outcome</title>
        <link rel="stylesheet" href="css/styles.css">
        <script src="js/script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>✅ Add Customer Outcome</h1>
            <%
                String name = (String) request.getAttribute("name");
            %>
            <div class="success-message">
                🎉 <b><%=name%></b> has been successfully added to the database! 🎉
            </div>
            <p>You can now view all customers or add more.</p>
            <div class="nav-links">
                <a href="index.html" class="btn">🏠 Home</a>
                <a href="menu.jsp" class="btn">📋 Menu</a>
                <a href="find_customer.jsp" class="btn">🔍 View All Customers</a>
            </div>
        </div>
    </body>
</html>