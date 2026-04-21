package com.bikeshop.servlet.component;

import com.bikeshop.dao.ComponentDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/add-component")
public class AddComponentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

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
            componentDao.add(reference, name, category, compatibleShimano, weightGrams, entryDate, price);
            
            response.sendRedirect("components.jsp?msg=Componente+anadido");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("new_component.jsp?error=database");
        } finally {
            Database.close();
        }
    }
}
