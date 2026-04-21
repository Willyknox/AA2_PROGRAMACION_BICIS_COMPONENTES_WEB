<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.BikeDao" %>
<%@ page import="com.bikeshop.model.Bike" %>
<%@ page import="java.util.List" %>
<%@ include file="includes/header.jsp" %>

<div class="row mb-3 align-items-center">
    <div class="col-md-6">
        <h2 class="fw-bold">Catálogo de Bicicletas</h2>
    </div>
    <% if ("admin".equals(role)) { %>
    <div class="col-md-6 text-md-end mt-3 mt-md-0">
        <a href="new_bike.jsp" class="btn btn-primary">Añadir Bicicleta</a>
    </div>
    <% } %>
</div>

<% 
    String msg = request.getParameter("msg");
    if (msg != null) { 
%>
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle"></i> <%= msg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<% 
    String error = request.getParameter("error");
    if (error != null) { 
%>
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle"></i> Error procesando la solicitud.
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<div class="card mb-4">
    <div class="card-body bg-light">
        <!-- Búsqueda con 2 criterios de acuerdo a requisitos -->
        <form method="get" action="bikes.jsp" class="row g-3">
            <div class="col-md-5">
                <input type="text" name="search" class="form-control" placeholder="Buscar por modelo o marca..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-secondary w-100">Buscar</button>
            </div>
            <% if (request.getParameter("search") != null) { %>
            <div class="col-md-2">
                <a href="bikes.jsp" class="btn btn-outline-secondary w-100">Limpiar</a>
            </div>
            <% } %>
        </form>
    </div>
</div>

<div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
    <%
        try {
            Database.connect();
            BikeDao bikeDao = Database.jdbi.onDemand(BikeDao.class);
            
            String search = request.getParameter("search");
            List<Bike> bikes;
            
            if (search != null && !search.isEmpty()) {
                bikes = bikeDao.search(search);
            } else {
                bikes = bikeDao.getAll();
            }
            
            if (bikes.isEmpty()) {
    %>
        <div class="col-12">
            <div class="alert alert-info border-0">No se encontraron bicicletas.</div>
        </div>
    <%      }
            
            for (Bike bike : bikes) {
    %>
        <div class="col">
            <div class="card h-100">
                <img src="images/<%= bike.getImage() != null && !bike.getImage().isEmpty() ? bike.getImage() : "default.jpg" %>" class="card-img-top p-3" alt="<%= bike.getModel() %>">
                <div class="card-body">
                    <span class="badge bg-secondary mb-2"><%= bike.getBrand() %></span>
                    <% if (bike.isEbike()) { %>
                        <span class="badge bg-success mb-2">E-Bike</span>
                    <% } %>
                    <h5 class="card-title fw-bold"><%= bike.getModel() %></h5>
                    <p class="card-text text-primary fw-bold fs-5"><%= bike.getPrice() %> €</p>
                    <p class="card-text small text-muted text-truncate"><%= bike.getDescription() != null ? bike.getDescription() : "Sin descripción." %></p>
                </div>
                <div class="card-footer bg-white d-flex justify-content-between p-3">
                    <a href="view_bike.jsp?id=<%= bike.getId() %>" class="btn btn-outline-secondary btn-sm">Ver</a>
                    
                    <% if ("admin".equals(role)) { %>
                    <div>
                        <a href="edit_bike.jsp?id=<%= bike.getId() %>" class="btn btn-outline-warning btn-sm">Editar</a>
                        <a href="delete-bike?id=<%= bike.getId() %>" class="btn btn-outline-danger btn-sm" onclick="return confirm('¿Seguro que deseas eliminar la bicicleta <%= bike.getModel() %>?');">Eliminar</a>
                    </div>
                    <% } %>
                </div>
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
