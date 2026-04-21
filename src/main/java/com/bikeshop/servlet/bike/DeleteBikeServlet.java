package com.bikeshop.servlet.bike;

import com.bikeshop.dao.BikeDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/delete-bike")
public class DeleteBikeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");

        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Database.connect();
                BikeDao bikeDao = Database.jdbi.onDemand(BikeDao.class);
                bikeDao.delete(id);
                
                response.sendRedirect("bikes.jsp?msg=Bicicleta+eliminada");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("bikes.jsp?error=database");
            } finally {
                Database.close();
            }
        } else {
            response.sendRedirect("bikes.jsp");
        }
    }
}
