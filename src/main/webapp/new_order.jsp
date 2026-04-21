<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.CustomerDao" %>
<%@ page import="com.bikeshop.dao.BikeDao" %>
<%@ page import="com.bikeshop.model.Customer" %>
<%@ page import="com.bikeshop.model.Bike" %>
<%@ page import="java.util.List" %>
<%@ include file="includes/header.jsp" %>
<%
    if (!"admin".equals(role)) {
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
            <div class="card-header bg-warning text-dark">
                <h4 class="mb-0 fw-bold"><i class="bi bi-plus-circle"></i> Nuevo Pedido</h4>
            </div>
            <div class="card-body p-4">
                <form action="add-order" method="post" class="needs-validation">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="customerId" class="form-label fw-bold">Cliente *</label>
                            <select class="form-select" id="customerId" name="customerId" required>
                                <option value="" selected disabled>Seleccionar cliente...</option>
                                <% if (customers != null) { 
                                    for (Customer c : customers) { %>
                                    <option value="<%= c.getId() %>"><%= c.getName() %> (<%= c.getNationalId() %>)</option>
                                <%  } 
                                   } %>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="bikeId" class="form-label fw-bold">Bicicleta *</label>
                            <select class="form-select" id="bikeId" name="bikeId" required>
                                <option value="" selected disabled>Seleccionar bicicleta...</option>
                                <% if (bikes != null) { 
                                    for (Bike b : bikes) { %>
                                    <option value="<%= b.getId() %>"><%= b.getBrand() %> <%= b.getModel() %> (<%= b.getPrice() %> €)</option>
                                <%  } 
                                   } %>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label for="orderDate" class="form-label fw-bold">Fecha del Pedido *</label>
                            <input type="date" class="form-control" id="orderDate" name="orderDate" required>
                        </div>
                        <div class="col-md-4">
                            <label for="totalAmount" class="form-label fw-bold">Importe Total (€) *</label>
                            <input type="number" step="0.01" min="0" class="form-control" id="totalAmount" name="totalAmount" required>
                        </div>
                        <div class="col-md-4">
                            <label for="status" class="form-label fw-bold">Estado del Pedido *</label>
                            <select class="form-select" id="status" name="status" required>
                                <option value="pendiente">Pendiente</option>
                                <option value="enviado">Enviado</option>
                                <option value="entregado">Entregado</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-check form-switch mb-4">
                        <input class="form-check-input" type="checkbox" role="switch" id="paid" name="paid">
                        <label class="form-check-label" for="paid">Pedido ya pagado</label>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="orders.jsp" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-warning fw-bold">Guardar Pedido</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    // Auto-set today's date
    document.getElementById('orderDate').valueAsDate = new Date();
</script>

<%@ include file="includes/footer.jsp" %>
