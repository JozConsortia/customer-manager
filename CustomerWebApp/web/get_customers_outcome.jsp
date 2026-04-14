<%-- 
    Document   : get_customers_outcome
    Created on : Apr 14, 2026, 6:30:10 PM
    Author     : mmako
--%>

<%@page import="za.ac.tut.entities.Customer"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Customers</title>
        <link rel="stylesheet" href="css/styles.css">
        <script src="js/script.js" defer></script>
    </head>
    <body>
        <div class="container">
            <h1>📋 All Customers List</h1>
            <%
                List<Customer> customers = (List<Customer>) request.getAttribute("customers");
                if(customers != null && !customers.isEmpty()) {
            %>
            <p>Below is the list of all customers found in the database:</p>
            <table>
                <%
                    for(int i = 0; i < customers.size(); i++){
                        Customer customer = customers.get(i);
                        Long id = customer.getId();
                        String name = customer.getName();
                        String surname = customer.getSurname();
                        String firstContact = customer.getContacts().get(0).getCellNr();
                        String secondContact = customer.getContacts().get(1).getCellNr();
                %>
                <tr>
                    <td><b>Customer ID:</b> <%=id%></td>
                    <td><b>Name:</b> <%=name%> <%=surname%></td>
                    <td><b>Cell:</b> <%=firstContact%></td>
                    <td><b>Next of Kin:</b> <%=secondContact%></td>
                </tr>
                <%
                    }
                %>
            </table>
            <%
                } else {
            %>
                <div class="success-message" style="background:#fed7d7; color:#742a2a;">
                    ⚠️ No customers found in the database. Please add customers first.
                </div>
            <%
                }
            %>
            <div class="nav-links">
                <a href="index.html" class="btn">🏠 Home</a>
                <a href="menu.jsp" class="btn">📋 Menu</a>
                <a href="add_customer.jsp" class="btn">➕ Add New Customer</a>
            </div>
        </div>
    </body>
</html>