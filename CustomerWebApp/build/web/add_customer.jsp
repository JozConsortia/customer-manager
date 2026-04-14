<%-- 
    Document   : add_customer
    Created on : Apr 14, 2026, 5:23:39 PM
    Author     : mmako
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Customer</title>
        <link rel="stylesheet" href="css/styles.css">
        <script src="js/script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>➕ Add A Customer</h1>
            <p>
                Please add customer details below:
            </p>
            <form action="AddCustomerServlet.do" method="POST">
                <label>Customer Number:</label>
                <input type="text" name="id" placeholder="e.g., 1001" required/>
                
                <label>Customer Name:</label>
                <input type="text" name="name" placeholder="First name" required/>
                
                <label>Customer Surname:</label>
                <input type="text" name="surname" placeholder="Last name" required/>
                
                <label>Customer Cell Number:</label>
                <input type="text" name="cellNr1" placeholder="+27 123 4567" required/>
                
                <label>Customer Next Of Kin Number:</label>
                <input type="text" name="cellNr2" placeholder="Emergency contact" required/>
                
                <input type="submit" value="✨ Add Customer ✨"/>
            </form>
            <div class="nav-links">
                <a href="menu.jsp" class="btn">⬅ Back to Menu</a>
                <a href="index.html" class="btn">🏠 Home</a>
            </div>
        </div>
    </body>
</html>