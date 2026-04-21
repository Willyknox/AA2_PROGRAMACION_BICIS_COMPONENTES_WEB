<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.CustomerDao" %>
<%@ page import="com.bikeshop.dao.BikeDao" %>
<%@ page import="com.bikeshop.model.Customer" %>
<%@ page import="com.bikeshop.model.Bike" %>
<%@ page import="com.bikeshop.model.Order" %>
<%@ page import="java.util.List" %>
<%@ include file="includes/header.jsp" %>
<%
    if (!"admin".equals(role)) {
        response.sendRedirect("orders.jsp");
        return;
    }

    Order orderToEdit = (Order) request.getAttribute("order");
    if (orderToEdit == null) {
        response.sendRedirect("orders.jsp");
        return;
    }

    List<Customer> customers = null;
    List<Bike> bikes = null;

    try {
        Database.connect();
        CustomerDao customerDao = Database.jdbi.onDemand(CustomerDao.class);
        BikeDao bikeDao = Database.jdbi.onDemand(BikeDao.class);
        customers = customerDao.getAll();
        bikes = bikeDao.getAll();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        Database.close();
    }
%>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card mt-4 shadow-sm">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0 fw-bold"><i class="bi bi-pencil-square"></i> Editar Pedido #<%= orderToEdit.getId() %></h4>
            </div>
            <div class="card-body p-4">
                <form action="edit-order" method="post" class="needs-validation">
                    <input type="hidden" name="id" value="<%= orderToEdit.getId() %>">
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="customerId" class="form-label fw-bold">Cliente *</label>
                            <select class="form-select" id="customerId" name="customerId" required>
                                <% if (customers != null) { 
                                    for (Customer c : customers) { 
                                        String selected = (c.getId() == orderToEdit.getCustomerId()) ? "selected" : "";
                                %>
                                    <option value="<%= c.getId() %>" <%= selected %>><%= c.getName() %> (<%= c.getNationalId() %>)</option>
                                <%  } 
                                   } %>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="bikeId" class="form-label fw-bold">Bicicleta *</label>
                            <select class="form-select" id="bikeId" name="bikeId" required>
                                <% if (bikes != null) { 
                                    for (Bike b : bikes) { 
                                        String selected = (b.getId() == orderToEdit.getBikeId()) ? "selected" : "";
                                %>
                                    <option value="<%= b.getId() %>" <%= selected %>><%= b.getBrand() %> <%= b.getModel() %> (<%= b.getPrice() %> €)</option>
                                <%  } 
                                   } %>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label for="orderDate" class="form-label fw-bold">Fecha del Pedido *</label>
                            <input type="date" class="form-control" id="orderDate" name="orderDate" value="<%= orderToEdit.getOrderDate() %>" required>
                        </div>
                        <div class="col-md-4">
                            <label for="totalAmount" class="form-label fw-bold">Importe Total (€) *</label>
                            <input type="number" step="0.01" min="0" class="form-control" id="totalAmount" name="totalAmount" value="<%= orderToEdit.getTotalAmount() %>" required>
                        </div>
                        <div class="col-md-4">
                            <label for="status" class="form-label fw-bold">Estado del Pedido *</label>
                            <select class="form-select" id="status" name="status" required>
                                <option value="pendiente" <%= "pendiente".equalsIgnoreCase(orderToEdit.getStatus()) ? "selected" : "" %>>Pendiente</option>
                                <option value="enviado" <%= "enviado".equalsIgnoreCase(orderToEdit.getStatus()) ? "selected" : "" %>>Enviado</option>
                                <option value="entregado" <%= "entregado".equalsIgnoreCase(orderToEdit.getStatus()) ? "selected" : "" %>>Entregado</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-check form-switch mb-4">
                        <input class="form-check-input" type="checkbox" role="switch" id="paid" name="paid" <%= orderToEdit.isPaid() ? "checked" : "" %>>
                        <label class="form-check-label" for="paid">Pedido ya pagado</label>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="orders.jsp" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-primary fw-bold">Actualizar Pedido</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
