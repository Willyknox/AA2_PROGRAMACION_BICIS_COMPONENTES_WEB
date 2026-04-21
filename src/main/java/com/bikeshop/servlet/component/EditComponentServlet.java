package com.bikeshop.servlet.component;

import com.bikeshop.dao.ComponentDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/edit-component")
public class EditComponentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(request.getParameter("id"));
        String reference = request.getParameter("reference");
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        boolean compatibleShimano = request.getParameter("compatibleShimano") != null;
        float weightGrams = Float.parseFloat(request.getParameter("weightGrams"));
        String entryDate = request.getParameter("entryDate");
        float price = Float.parseFloat(request.getParameter("price"));

        try {
            Database.connect();
            ComponentDao componentDao = Database.jdbi.onDemand(ComponentDao.class);
            componentDao.modify(reference, name, category, compatibleShimano, weightGrams, entryDate, price, id);
            
            response.sendRedirect("components.jsp?msg=Componente+modificado");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("edit_component.jsp?id=" + id + "&error=database");
        } finally {
            Database.close();
        }
    }
}
