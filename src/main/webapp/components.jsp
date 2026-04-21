<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.ComponentDao" %>
<%@ page import="com.bikeshop.model.Component" %>
<%@ page import="java.util.List" %>
<%@ include file="includes/header.jsp" %>

<div class="row mb-3 align-items-center">
    <div class="col-md-6">
        <h2 class="fw-bold">Componentes</h2>
    </div>
    <% if ("admin".equals(role)) { %>
    <div class="col-md-6 text-md-end mt-3 mt-md-0">
        <a href="new_component.jsp" class="btn btn-success">Nuevo Componente</a>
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

<div class="card">
    <div class="card-body bg-light">
        <form method="get" action="components.jsp" class="row g-3">
            <div class="col-md-5">
                <input type="text" name="search" class="form-control" placeholder="Buscar por nombre o categoría..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-secondary w-100">Buscar</button>
            </div>
            <% if (request.getParameter("search") != null) { %>
            <div class="col-md-2">
                <a href="components.jsp" class="btn btn-outline-secondary w-100">Limpiar</a>
            </div>
            <% } %>
        </form>
    </div>
</div>

<div class="card mt-4">
    <div class="table-responsive">
        <table class="table table-striped mb-0">
            <thead class="table-dark">
                <tr>
                    <th>Ref.</th>
                    <th>Nombre</th>
                    <th>Categoría</th>
                    <th>Shimano</th>
                    <th>Peso (g)</th>
                    <th>Precio</th>
                    <% if ("admin".equals(role)) { %>
                    <th class="text-end">Acciones</th>
                    <% } %>
                </tr>
            </thead>
            <tbody>
            <%
                try {
                    Database.connect();
                    ComponentDao dao = Database.jdbi.onDemand(ComponentDao.class);
                    
                    String search = request.getParameter("search");
                    List<Component> components;
                    
                    if (search != null && !search.isEmpty()) {
                        components = dao.search(search);
                    } else {
                        components = dao.getAll();
                    }
                    
                    if (components.isEmpty()) {
            %>
                <tr>
                    <td colspan="7" class="text-center text-muted py-4">No se encontraron componentes.</td>
                </tr>
            <%      }
                    
                    for (Component c : components) {
            %>
                <tr>
                    <td class="fw-bold text-muted"><%= c.getReference() %></td>
                    <td><%= c.getName() %></td>
                    <td><span class="badge bg-secondary"><%= c.getCategory() %></span></td>
                    <td><%= c.isCompatibleShimano() ? "Sí" : "No" %></td>
                    <td><%= c.getWeightGrams() %> g</td>
                    <td class="fw-bold"><%= c.getPrice() %> €</td>
                    
                    <% if ("admin".equals(role)) { %>
                    <td class="text-end">
                        <a href="edit_component.jsp?id=<%= c.getId() %>" class="btn btn-sm btn-warning">Editar</a>
                        <a href="delete-component?id=<%= c.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('¿Eliminar componente?');">Eliminar</a>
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
