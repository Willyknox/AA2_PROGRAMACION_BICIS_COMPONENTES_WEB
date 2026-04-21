package com.bikeshop.servlet.order;

import com.bikeshop.dao.Database;
import com.bikeshop.dao.OrderDao;
import com.bikeshop.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/edit-order")
public class EditOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect("orders.jsp");
            return;
        }

        int id = Integer.parseInt(idStr);

        try {
            Database.connect();
            OrderDao orderDao = Database.jdbi.onDemand(OrderDao.class);
            Order order = orderDao.getById(id);

            if (order != null) {
                request.setAttribute("order", order);
                request.getRequestDispatcher("edit_order.jsp").forward(request, response);
            } else {
                response.sendRedirect("orders.jsp?error=notfound");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("orders.jsp?error=database");
        } finally {
            Database.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(request.getParameter("id"));
        int customerId = Integer.parseInt(request.getParameter("customerId"));
        int bikeId = Integer.parseInt(request.getParameter("bikeId"));
        String orderDate = request.getParameter("orderDate");
        float totalAmount = Float.parseFloat(request.getParameter("totalAmount"));
        String status = request.getParameter("status");
        boolean isPaid = request.getParameter("paid") != null;

        try {
            Database.connect();
            OrderDao orderDao = Database.jdbi.onDemand(OrderDao.class);
            orderDao.modify(customerId, bikeId, orderDate, totalAmount, status, isPaid, id);
            
            response.sendRedirect("orders.jsp?msg=Pedido+actualizado");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("edit-order?id=" + id + "&error=database");
        } finally {
            Database.close();
        }
    }
}
