<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String pageTitle = (String) request.getAttribute("pageTitle");
String pageDescription = (String) request.getAttribute("pageDescription");

if (pageTitle == null) {
    pageTitle = "Panel del Sistema";
}

if (pageDescription == null) {
    pageDescription = "Gestion del sistema";
}
%>

<div class="page-header">
    <h1><%= pageTitle %></h1>
    <p><%= pageDescription %></p>
</div>