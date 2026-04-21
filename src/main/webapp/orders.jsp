<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.OrderDao" %>
<%@ page import="com.bikeshop.model.Order" %>
<%@ page import="java.util.List" %>
<%@ include file="includes/header.jsp" %>

<div class="row mb-3 align-items-center">
    <div class="col-md-6">
        <h2 class="fw-bold"><i class="bi bi-bag-check"></i> Pedidos</h2>
    </div>
    <% if ("admin".equals(role)) { %>
    <div class="col-md-6 text-md-end mt-3 mt-md-0">
        <a href="new_order.jsp" class="btn btn-warning"><i class="bi bi-plus-circle"></i> Nuevo Pedido</a>
    </div>
    <% } %>
</div>

<% 
    String msg = request.getParameter("msg");
    if (msg != null) { 
%>
    <div class="alert alert-warning alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle"></i> <%= msg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<div class="card shadow border-0 mt-4">
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
            <thead class="table-light">
                <tr>
                    <th>ID Pedido</th>
                    <th>ID Cliente</th>
                    <th>ID Bici</th>
                    <th>Fecha</th>
                    <th>Estado</th>
                    <th>Importe</th>
                    <th>Pagado</th>
                    <% if ("admin".equals(role)) { %>
                    <th class="text-end">Acciones</th>
                    <% } %>
                </tr>
            </thead>
            <tbody>
            <%
                try {
                    Database.connect();
                    OrderDao dao = Database.jdbi.onDemand(OrderDao.class);
                    
                    List<Order> orders = dao.getAll();
                    
                    if (orders.isEmpty()) {
            %>
                <tr>
                    <td colspan="8" class="text-center text-muted py-4">No hay pedidos registrados.</td>
                </tr>
            <%      }
                    
                    for (Order o : orders) {
                        String btnClass = "secondary";
                        if ("entregado".equalsIgnoreCase(o.getStatus())) btnClass = "success";
                        if ("pendiente".equalsIgnoreCase(o.getStatus())) btnClass = "warning text-dark";
                        if ("enviado".equalsIgnoreCase(o.getStatus())) btnClass = "primary";
            %>
                <tr>
                    <td class="fw-bold">#<%= o.getId() %></td>
                    <td>CUS-<%= o.getCustomerId() %></td>
                    <td>BIK-<%= o.getBikeId() %></td>
                    <td><%= o.getOrderDate() %></td>
                    <td><span class="badge bg-<%= btnClass %>"><%= o.getStatus().toUpperCase() %></span></td>
                    <td class="fw-bold"><%= o.getTotalAmount() %> €</td>
                    <td>
                        <%= o.isPaid() ? "<span class='badge bg-success'><i class='bi bi-check'></i> Sí</span>" : "<span class='badge bg-danger'><i class='bi bi-x'></i> No</span>" %>
                    </td>
                    
                    <% if ("admin".equals(role)) { %>
                    <td class="text-end">
                        <a href="edit-order?id=<%= o.getId() %>" class="btn btn-sm btn-outline-primary me-2">Editar</a>
                        <a href="delete-order?id=<%= o.getId() %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('¿Cancelar y eliminar pedido?');">Eliminar</a>
                    </td>
                    <% } %>
                </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    Database.close();
                }
            %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
