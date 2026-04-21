package com.bikeshop.servlet.customer;

import com.bikeshop.dao.CustomerDao;
import com.bikeshop.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/add-customer") // Esta anotación define la URL por la que responde este Servlet
public class AddCustomerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Aseguramos que los caracteres especiales (como acentos) se lean correctamente
        request.setCharacterEncoding("UTF-8");

        // Obtenemos los parámetros enviados desde el formulario (etiquetas <input name="...">)
        String nationalId = request.getParameter("nationalId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        
        // Convertimos los tipos de texto (String) a números donde sea necesario
        int loyaltyPoints = Integer.parseInt(request.getParameter("loyaltyPoints"));
        float balance = Float.parseFloat(request.getParameter("balance"));
        
        // Los checkbox no envían "false", sino que si no están marcados mandan null
        boolean isMember = request.getParameter("member") != null;
        
        String registrationDate = request.getParameter("registrationDate");
        // FIX: Si la fecha viene vacía (ej. navegador que no soporta datepicker), usar la fecha actual o null
        // MariaDB no acepta un texto vacío '' como fecha válida.
        if (registrationDate == null || registrationDate.trim().isEmpty()) {
            registrationDate = java.time.LocalDate.now().toString(); // Asigna la fecha de hoy por defecto "YYYY-MM-DD"
        }

        try {
            // 1. Abrimos conexión a la base de datos
            Database.connect();
            
            // 2. Instanciamos nuestro DAO (Data Access Object) que maneja las SQL
            CustomerDao customerDao = Database.jdbi.onDemand(CustomerDao.class);
            
            // 3. Ejecutamos la inserción con los datos recibidos
            customerDao.add(nationalId, name, email, loyaltyPoints, balance, isMember, registrationDate);
            
            // 4. Si todo va bien, redirigimos a la lista con un mensaje de éxito
            response.sendRedirect("customers.jsp?msg=Cliente+anadido");
        } catch (Exception e) {
            e.printStackTrace();
            // Si algo falla (ej. DNI duplicado), volvemos al formulario con un error
            response.sendRedirect("new_customer.jsp?error=database");
        } finally {
            // MUY IMPORTANTE: Siempre cerrar la conexión, incluso si hubo error, 
            // para no saturar el servidor ("connection leak").
            Database.close();
        }
    }
}
