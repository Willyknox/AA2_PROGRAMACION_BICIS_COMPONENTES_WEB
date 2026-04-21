package com.bikeshop.servlet.order;

import com.bikeshop.dao.Database;
import com.bikeshop.dao.OrderDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/add-order")
public class AddOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        int customerId = Integer.parseInt(request.getParameter("customerId"));
        int bikeId = Integer.parseInt(request.getParameter("bikeId"));
        String orderDate = request.getParameter("orderDate");
        float totalAmount = Float.parseFloat(request.getParameter("totalAmount"));
        String status = request.getParameter("status");
        boolean isPaid = request.getParameter("paid") != null;

        try {
            Database.connect();
            OrderDao orderDao = Database.jdbi.onDemand(OrderDao.class);
            orderDao.add(customerId, bikeId, orderDate, totalAmount, status, isPaid);
            
            response.sendRedirect("orders.jsp?msg=Pedido+anadido");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("new_order.jsp?error=database");
        } finally {
            Database.close();
        }
    }
}
