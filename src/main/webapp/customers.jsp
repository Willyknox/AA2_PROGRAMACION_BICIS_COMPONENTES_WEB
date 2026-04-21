<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.CustomerDao" %>
<%@ page import="com.bikeshop.model.Customer" %>
<%@ page import="java.util.List" %>
<%@ include file="includes/header.jsp" %>

<div class="row mb-3 align-items-center">
    <div class="col-md-6">
        <h2 class="fw-bold">Clientes</h2>
    </div>
    <% if ("admin".equals(role)) { %>
    <div class="col-md-6 text-md-end mt-3 mt-md-0">
        <a href="new_customer.jsp" class="btn btn-info text-white">Nuevo Cliente</a>
    </div>
    <% } %>
</div>

<% 
    String msg = request.getParameter("msg");
    if (msg != null) { 
%>
    <div class="alert alert-info alert-dismissible fade show" role="alert">
        <i class="bi bi-info-circle"></i> <%= msg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<div class="card">
    <div class="card-body bg-light">
        <form method="get" action="customers.jsp" class="row g-3">
            <div class="col-md-5">
                <input type="text" name="search" class="form-control" placeholder="Buscar por nombre o email..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-secondary w-100">Buscar</button>
            </div>
            <% if (request.getParameter("search") != null) { %>
            <div class="col-md-2">
                <a href="customers.jsp" class="btn btn-outline-secondary w-100">Limpiar</a>
            </div>
            <% } %>
        </form>
    </div>
</div>

<div class="row g-4 mt-2">
<%
    try {
        Database.connect();
        CustomerDao dao = Database.jdbi.onDemand(CustomerDao.class);
        
        String search = request.getParameter("search");
        List<Customer> customers;
        
        if (search != null && !search.isEmpty()) {
            customers = dao.search(search);
        } else {
            customers = dao.getAll();
        }
        
        if (customers.isEmpty()) {
%>
    <div class="col-12">
        <div class="alert alert-info border-0">No se encontraron clientes.</div>
    </div>
<%      }
        
        for (Customer c : customers) {
%>
    <div class="col-md-6 col-lg-4">
        <div class="card h-100">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="card-title fw-bold mb-0"><%= c.getName() %></h5>
                    <% if (c.isMember()) { %>
                        <span class="badge bg-warning text-dark">Socio</span>
                    <% } %>
                </div>
                <p class="mb-1 text-muted"><%= c.getNationalId() %></p>
                <p class="mb-3 text-muted"><%= c.getEmail() %></p>
                
                <div class="row mt-3 text-center border-top pt-3">
                    <div class="col-6 border-end">
                        <div class="text-xs text-muted mb-1">Puntos</div>
                        <div class="fw-bold text-success"><%= c.getLoyaltyPoints() %> pts</div>
                    </div>
                    <div class="col-6">
                        <div class="text-xs text-muted mb-1">Saldo</div>
                        <div class="fw-bold"><%= c.getBalance() %> €</div>
                    </div>
                </div>
            </div>
            <% if ("admin".equals(role)) { %>
            <div class="card-footer bg-light d-flex justify-content-between py-3">
                <a href="edit_customer.jsp?id=<%= c.getId() %>" class="btn btn-sm btn-outline-secondary w-50 me-2">Editar</a>
                <a href="delete-customer?id=<%= c.getId() %>" class="btn btn-sm btn-outline-danger w-50" onclick="return confirm('¿Eliminar cliente?');">Borrar</a>
            </div>
            <% } %>
        </div>
    </div>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        Database.close();
    }
%>
</div>

<%@ include file="includes/footer.jsp" %>
