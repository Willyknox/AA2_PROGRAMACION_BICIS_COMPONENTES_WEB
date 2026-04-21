package com.bikeshop.servlet.bike;

import com.bikeshop.dao.BikeDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

@WebServlet("/edit-bike")
@MultipartConfig
public class EditBikeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(request.getParameter("id"));
        String model = request.getParameter("model");
        String brand = request.getParameter("brand");
        int tireInches = Integer.parseInt(request.getParameter("tireInches"));
        float price = Float.parseFloat(request.getParameter("price"));
        boolean isEbike = request.getParameter("ebike") != null;
        String launchDate = request.getParameter("launchDate");
        String description = request.getParameter("description");
        String currentImage = request.getParameter("currentImage");

        // Image upload handling (if they uploaded a new one)
        Part filePart = request.getPart("image");
        String imageFileName = currentImage; // Default to existing image
        
        if (filePart != null && filePart.getSize() > 0) {
            String originFileName = filePart.getSubmittedFileName();
            imageFileName = UUID.randomUUID().toString() + "_" + originFileName;
            
            String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            
            Path filePath = Paths.get(uploadPath, imageFileName);
            try (InputStream input = filePart.getInputStream()) {
                Files.copy(input, filePath);
            }
        }

        try {
            Database.connect();
            BikeDao bikeDao = Database.jdbi.onDemand(BikeDao.class);
            bikeDao.modify(model, brand, tireInches, price, isEbike, launchDate, imageFileName, description, id);
            
            response.sendRedirect("bikes.jsp?msg=Bicicleta+modificada");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("edit_bike.jsp?id=" + id + "&error=database");
        } finally {
            Database.close();
        }
    }
}
