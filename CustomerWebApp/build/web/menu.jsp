<%-- 
    Document   : menu
    Created on : Apr 14, 2026, 5:21:23 PM
    Author     : mmako
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Menu - Customer Manager</title>
        <link rel="stylesheet" href="css/styles.css">
        <script src="js/script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>📋 Menu</h1>
            <p>
                Please select one operation below:
            </p>
            <ol style="margin-left: 1.5rem;">
                <li>
                    Click <a href="add_customer.jsp" class="btn">➕ here</a> to add customer.
                </li>
                <li>
                    Click <a href="find_customer.jsp" class="btn">🔍 here</a> to find all customers.
                </li>
            </ol>
            <div class="nav-links">
                <li><a href="index.html" class="btn">🏠 Home</a></li>
            </div>
        </div>
    </body>
</html>