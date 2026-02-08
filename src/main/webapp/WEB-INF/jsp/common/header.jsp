<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Bus Reservation System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <div class="container-fluid">

        <!-- LEFT SPACER (keeps center alignment perfect) -->
        <div class="navbar-brand invisible">
            BusReservation
        </div>

        <!-- CENTER TITLE -->
        <div class="mx-auto">
            <span class="navbar-brand fw-bold">
                Bus Reservation System
            </span>
        </div>

        <!-- RIGHT : LOGOUT -->
        <div class="d-flex">
            <a href="${pageContext.request.contextPath}/"
               class="nav-link text-light">
                Logout
            </a>
        </div>

    </div>
</nav>

<!-- PAGE CONTENT START -->
<div class="container mt-4">
