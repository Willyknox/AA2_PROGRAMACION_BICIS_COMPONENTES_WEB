<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
    
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BikeShop AA2</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-light mb-4 border-bottom">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp">
            BikeShop
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="bikes.jsp">Bicicletas</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="components.jsp">Componentes</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="customers.jsp">Clientes</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="orders.jsp">Pedidos</a>
                </li>
            </ul>
            <ul class="navbar-nav mb-2 mb-lg-0 align-items-center">
                <li class="nav-item me-3">
                    <span class="text-dark">
                        <%=username%> (<%=role%>)
                    </span>
                </li>
                <li class="nav-item">
                    <a href="logout" class="btn btn-outline-dark btn-sm">Salir</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="container mb-5">
