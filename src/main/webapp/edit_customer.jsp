<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.CustomerDao" %>
<%@ page import="com.bikeshop.model.Customer" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>
<%
    if (!"admin".equals(role)) {
        response.sendRedirect("customers.jsp");
        return;
    }
    
    int id = Integer.parseInt(request.getParameter("id"));
    Customer c = null;
    
    try {
        Database.connect();
        CustomerDao dao = Database.jdbi.onDemand(CustomerDao.class);
        c = dao.getById(id);
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        Database.close();
    }
    
    if (c == null) {
        response.sendRedirect("customers.jsp");
        return;
    }
%>

<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card shadow border-0">
            <div class="card-header bg-custom-dark text-white">
                <h4 class="mb-0"><i class="bi bi-pencil"></i> Editar Cliente: <%= c.getName() %></h4>
            </div>
            <div class="card-body p-4">
                <form action="edit-customer" method="post" class="needs-validation">
                    <input type="hidden" name="id" value="<%= c.getId() %>">
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="nationalId" class="form-label fw-bold">DNI/Pasaporte *</label>
                            <input type="text" class="form-control" id="nationalId" name="nationalId" value="<%= c.getNationalId() %>" required>
                        </div>
                        <div class="col-md-6">
                            <label for="name" class="form-label fw-bold">Nombre Completo *</label>
                            <input type="text" class="form-control" id="name" name="name" value="<%= c.getName() %>" required>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="email" class="form-label fw-bold">Correo Electrónico *</label>
                            <input type="email" class="form-control" id="email" name="email" value="<%= c.getEmail() %>" required>
                        </div>
                        <div class="col-md-6">
                            <label for="registrationDate" class="form-label fw-bold">Fecha Registro</label>
                            <input type="date" class="form-control" id="registrationDate" name="registrationDate" value="<%= c.getRegistrationDate() %>">
                        </div>
                    </div>
                    
                    <div class="row mb-4">
                        <div class="col-md-4">
                            <label for="loyaltyPoints" class="form-label fw-bold">Puntos Fidelidad</label>
                            <input type="number" class="form-control" id="loyaltyPoints" name="loyaltyPoints" value="<%= c.getLoyaltyPoints() %>" required>
                        </div>
                        <div class="col-md-4">
                            <label for="balance" class="form-label fw-bold">Saldo Actual (€)</label>
                            <input type="number" step="0.01" class="form-control" id="balance" name="balance" value="<%= c.getBalance() %>" required>
                        </div>
                        <div class="col-md-4 d-flex align-items-end">
                            <div class="form-check form-switch mb-2">
                                <input class="form-check-input" type="checkbox" role="switch" id="member" name="member" <%= c.isMember() ? "checked" : "" %>>
                                <label class="form-check-label fw-bold" for="member">Es Socio VIP</label>
                            </div>
                        </div>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="customers.jsp" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-warning"><i class="bi bi-save"></i> Actualizar Cliente</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
