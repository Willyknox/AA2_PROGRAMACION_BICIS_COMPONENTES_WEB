package com.bikeshop.servlet.order;

import com.bikeshop.dao.Database;
import com.bikeshop.dao.OrderDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/delete-order")
public class DeleteOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");

        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Database.connect();
                OrderDao orderDao = Database.jdbi.onDemand(OrderDao.class);
                orderDao.delete(id);
                
                response.sendRedirect("orders.jsp?msg=Pedido+eliminado");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("orders.jsp?error=database");
            } finally {
                Database.close();
            }
        } else {
            response.sendRedirect("orders.jsp");
        }
    }
}
