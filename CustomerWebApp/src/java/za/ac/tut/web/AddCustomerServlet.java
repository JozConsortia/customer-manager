/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.CustomerFacadeLocal;
import za.ac.tut.entities.Contact;
import za.ac.tut.entities.Customer;

/**
 *
 * @author mmako
 */
public class AddCustomerServlet extends HttpServlet {

    @EJB CustomerFacadeLocal cfl;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        String name = request.getParameter("name");
        String surname = request.getParameter("surname");
        String contactNr = request.getParameter("cellNr1");
        String nextKinNr = request.getParameter("cellNr2");
        
        Customer customer = createContact(id, name, surname, contactNr, nextKinNr);
        cfl.create(customer);
        
        request.setAttribute("name", name);
        
        RequestDispatcher disp = request.getRequestDispatcher("add_customer_outcome.jsp");
        disp.forward(request, response);
    }

    private Customer createContact(Long id, String name, String surname, String contactNr, String nextKinNr) {
        
        
        Contact contact1 = new Contact();
        contact1.setCellNr(contactNr);
        Contact contact2 = new Contact();
        contact2.setCellNr(nextKinNr);
        
        List<Contact> contacts = new ArrayList<>();
        contacts.add(contact1);
        contacts.add(contact2);
        
        Customer c = new Customer();
        c.setId(id);
        c.setName(name);
        c.setSurname(surname);
        c.setContacts(contacts);
        c.setCreationDate(new Date());
        
        return c;
    }
}
