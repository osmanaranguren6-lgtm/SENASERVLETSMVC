<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Test</title>
</head>
<body>
    <h1>Test Page</h1>
    <p>Context Path: <%= request.getContextPath() %></p>
    <p>Servlet Context Name: <%= application.getServletContextName() %></p>
    <p>Server Info: <%= application.getServerInfo() %></p>

    <h2>Links to test:</h2>
    <ul>
        <li><a href="<%= request.getContextPath() %>/programas">Programas Servlet</a></li>
        <li><a href="<%= request.getContextPath() %>/fichas">Fichas Servlet</a></li>
        <li><a href="<%= request.getContextPath() %>/aprendices">Aprendices Servlet</a></li>
    </ul>
</body>
</html>
