package com.bikeshop.servlet.customer;

import com.bikeshop.dao.CustomerDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/edit-customer")
public class EditCustomerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(request.getParameter("id"));
        String nationalId = request.getParameter("nationalId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        int loyaltyPoints = Integer.parseInt(request.getParameter("loyaltyPoints"));
        float balance = Float.parseFloat(request.getParameter("balance"));
        boolean isMember = request.getParameter("member") != null;
        String registrationDate = request.getParameter("registrationDate");

        try {
            Database.connect();
            CustomerDao customerDao = Database.jdbi.onDemand(CustomerDao.class);
            customerDao.modify(nationalId, name, email, loyaltyPoints, balance, isMember, registrationDate, id);
            
            response.sendRedirect("customers.jsp?msg=Cliente+modificado");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("edit_customer.jsp?id=" + id + "&error=database");
        } finally {
            Database.close();
        }
    }
}
