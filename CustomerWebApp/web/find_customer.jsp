<%-- 
    Document   : find_customer
    Created on : Apr 14, 2026, 5:28:56 PM
    Author     : mmako
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Customers</title>
        <link rel="stylesheet" href="css/styles.css">
        <script src="js/script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>🔍 Get All Customers</h1>
            <p>
                Please click the button below to retrieve information of all customers from the database:
            </p>
            <form action="GetAllCustomersServlet.do" method="GET">
                <input type="submit" value="📋 Fetch All Customers 📋" style="font-size: 1.1rem; padding: 15px 30px;"/>
            </form>
            <div class="nav-links">
                <a href="menu.jsp" class="btn">⬅ Back to Menu</a>
                <a href="index.html" class="btn">🏠 Home</a>
            </div>
        </div>
    </body>
</html>