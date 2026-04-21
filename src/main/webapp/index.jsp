<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.BikeDao" %>
<%@ page import="com.bikeshop.dao.ComponentDao" %>
<%@ page import="com.bikeshop.dao.CustomerDao" %>
<%@ page import="com.bikeshop.dao.OrderDao" %>
<%@ include file="includes/header.jsp" %>

<%
    int bikeCount = 0;
    int componentCount = 0;
    int customerCount = 0;
    int orderCount = 0;
    
    try {
        Database.connect();
        BikeDao bikeDao = Database.jdbi.onDemand(BikeDao.class);
        ComponentDao componentDao = Database.jdbi.onDemand(ComponentDao.class);
        CustomerDao customerDao = Database.jdbi.onDemand(CustomerDao.class);
        OrderDao orderDao = Database.jdbi.onDemand(OrderDao.class);
        
        bikeCount = bikeDao.getAll().size();
        componentCount = componentDao.getAll().size();
        customerCount = customerDao.getAll().size();
        orderCount = orderDao.getAll().size();
        
        // Cargar últimos elementos o más rentables de forma genérica
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        Database.close();
    }
%>

<div class="row mb-4">
    <div class="col-12 text-center text-md-start">
        <h1 class="display-6 fw-bold">Dashboard</h1>
        <p class="text-muted">Bienvenido al panel de gestión de BikeShop, <strong><%=username%></strong>.</p>
    </div>
</div>

<div class="row g-4 mb-5">
    <!-- Card Bicicletas -->
    <div class="col-md-6 col-lg-3">
        <div class="card h-100 py-2">
            <div class="card-body">
                <h5 class="card-title">Bicicletas en Stock</h5>
                <p class="card-text fs-4 text-primary"><%= bikeCount %> unidades</p>
                <a href="bikes.jsp" class="btn btn-primary">Gestionar</a>
            </div>
        </div>
    </div>

    <!-- Card Componentes -->
    <div class="col-md-6 col-lg-3">
        <div class="card h-100 py-2">
            <div class="card-body">
                <h5 class="card-title">Componentes</h5>
                <p class="card-text fs-4 text-success"><%= componentCount %> refs</p>
                <a href="components.jsp" class="btn btn-success">Gestionar</a>
            </div>
        </div>
    </div>

    <!-- Card Clientes -->
    <div class="col-md-6 col-lg-3">
        <div class="card h-100 py-2">
            <div class="card-body">
                <h5 class="card-title">Clientes</h5>
                <p class="card-text fs-4 text-info"><%= customerCount %> total</p>
                <a href="customers.jsp" class="btn btn-info">Gestionar</a>
            </div>
        </div>
    </div>

    <!-- Card Pedidos -->
    <div class="col-md-6 col-lg-3">
        <div class="card h-100 py-2">
            <div class="card-body">
                <h5 class="card-title">Pedidos</h5>
                <p class="card-text fs-4 text-warning"><%= orderCount %> cursados</p>
                <a href="orders.jsp" class="btn btn-warning">Gestionar</a>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-12">
        <div class="card">
            <div class="card-header">
                <h6 class="m-0">Operaciones</h6>
            </div>
            <div class="card-body">
                <% if ("admin".equals(role)) { %>
                <div class="d-flex gap-3 flex-wrap">
                    <a href="new_bike.jsp" class="btn btn-outline-secondary">Nueva Bici</a>
                    <a href="new_component.jsp" class="btn btn-outline-secondary">Nuevo Componente</a>
                    <a href="new_customer.jsp" class="btn btn-outline-secondary">Nuevo Cliente</a>
                    <a href="new_order.jsp" class="btn btn-outline-secondary">Nuevo Pedido</a>
                </div>
                <% } else { %>
                <div class="alert alert-info">
                    Tienes permisos de solo lectura.
                </div>
                <% } %>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
