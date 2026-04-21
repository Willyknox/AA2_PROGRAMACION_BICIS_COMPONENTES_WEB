package com.bikeshop.servlet.customer;

import com.bikeshop.dao.CustomerDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/delete-customer")
public class DeleteCustomerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");

        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Database.connect();
                CustomerDao customerDao = Database.jdbi.onDemand(CustomerDao.class);
                customerDao.delete(id);
                
                response.sendRedirect("customers.jsp?msg=Cliente+eliminado");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("customers.jsp?error=database");
            } finally {
                Database.close();
            }
        } else {
            response.sendRedirect("customers.jsp");
        }
    }
}
