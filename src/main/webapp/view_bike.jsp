<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.BikeDao" %>
<%@ page import="com.bikeshop.model.Bike" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>

<%
    String idStr = request.getParameter("id");
    if (idStr == null || idStr.isEmpty()) {
        response.sendRedirect("bikes.jsp");
        return;
    }

    int id = Integer.parseInt(idStr);
    Bike bike = null;

    try {
        Database.connect();
        BikeDao bikeDao = Database.jdbi.onDemand(BikeDao.class);
        bike = bikeDao.getById(id);
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        Database.close();
    }

    if (bike == null) {
        response.sendRedirect("bikes.jsp?error=notfound");
        return;
    }
%>

<div class="row mb-4">
    <div class="col-12">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="bikes.jsp">Bicicletas</a></li>
                <li class="breadcrumb-item active" aria-current="page"><%= bike.getModel() %></li>
            </ol>
        </nav>
    </div>
</div>

<div class="card border-0 shadow-sm overflow-hidden">
    <div class="row g-0">
        <div class="col-lg-6 bg-light d-flex align-items-center justify-content-center">
            <img
                src="images/<%= bike.getImage() != null && !bike.getImage().isEmpty() ? bike.getImage() : "default.jpg" %>"
                alt="<%= bike.getModel() %>"
                class="img-fluid w-100"
                style="max-height: 460px; object-fit: cover;"
            >
        </div>
        <div class="col-lg-6">
            <div class="card-body p-4 p-lg-5">
                <div class="d-flex flex-wrap gap-2 mb-3">
                    <span class="badge bg-dark fs-6"><%= bike.getBrand() %></span>
                    <% if (bike.isEbike()) { %>
                        <span class="badge bg-success fs-6"><i class="bi bi-lightning-fill"></i> E-Bike</span>
                    <% } %>
                </div>

                <h2 class="card-title fw-bold"><%= bike.getModel() %></h2>
                <h3 class="text-warning fw-bold mb-4"><%= bike.getPrice() %> €</h3>

                <p class="card-text mb-4 text-muted">
                    <%= bike.getDescription() != null ? bike.getDescription() : "Sin descripción disponible." %>
                </p>

                <ul class="list-group list-group-flush mb-4">
                    <li class="list-group-item px-0"><strong>Marca:</strong> <%= bike.getBrand() %></li>
                    <li class="list-group-item px-0"><strong>Ruedas:</strong> <%= bike.getTireInches() %>"</li>
                    <li class="list-group-item px-0"><strong>Lanzamiento:</strong> <%= bike.getLaunchDate() != null ? bike.getLaunchDate() : "Desconocido" %></li>
                    <li class="list-group-item px-0"><strong>Tipo:</strong> <%= bike.isEbike() ? "Eléctrica" : "Convencional" %></li>
                </ul>

                <div class="d-flex flex-wrap gap-2 mt-4">
                    <a href="bikes.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Volver</a>
                    <% if ("admin".equals(role)) { %>
                        <a href="edit_bike.jsp?id=<%= bike.getId() %>" class="btn btn-warning"><i class="bi bi-pencil"></i> Editar</a>
                        <a href="delete-bike?id=<%= bike.getId() %>" class="btn btn-outline-danger" onclick="return confirm('¿Eliminar definitivamente?');"><i class="bi bi-trash"></i> Eliminar</a>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
