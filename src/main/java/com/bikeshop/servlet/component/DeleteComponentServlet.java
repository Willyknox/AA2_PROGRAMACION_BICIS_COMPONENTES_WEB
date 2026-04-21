package com.bikeshop.servlet.component;

import com.bikeshop.dao.ComponentDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/delete-component")
public class DeleteComponentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");

        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Database.connect();
                ComponentDao componentDao = Database.jdbi.onDemand(ComponentDao.class);
                componentDao.delete(id);
                
                response.sendRedirect("components.jsp?msg=Componente+eliminado");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("components.jsp?error=database");
            } finally {
                Database.close();
            }
        } else {
            response.sendRedirect("components.jsp");
        }
    }
}
