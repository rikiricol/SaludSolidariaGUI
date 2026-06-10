<%@ page import="models.Usuario"%>
<%
Usuario usuarioSidebar = (Usuario) session.getAttribute("usuario");

if (usuarioSidebar == null) {
    response.sendRedirect(request.getContextPath() + "/login");
    return;
}

String rolSidebar = usuarioSidebar.getRol();
String currentPage = (String) request.getAttribute("currentPage");
if (currentPage == null) {
    currentPage = "";
}
%>

<div class="layout">
    <aside class="sidebar-pro">
        <div class="sidebar-brand">
            <h2>Salud Solidaria</h2>

        </div>
        <div class="sidebar-brand" style="display: flex; align-items: center; gap: 0.5px; padding: 0.3px;">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/side-bar.css">
    <img src="${pageContext.request.contextPath}/assets/img/logosalud.png" 
         alt="Logo" style="width: 150px; height: 140px; ">
</div>

        <div class="sidebar-user">
            <div><strong><%= usuarioSidebar.getUsuario() %></strong></div>
            <div class="sidebar-role"><%= usuarioSidebar.getRol() %></div>
        </div>

        <nav class="sidebar-nav">
            <a class="<%= "dashboard".equals(currentPage) ? "active" : "" %>" href="<%=request.getContextPath()%>/dashboard">Dashboard</a>

            <% if ("ADMIN".equals(rolSidebar) || "RECEPCION".equals(rolSidebar) || "TRABAJO_SOCIAL".equals(rolSidebar) || "MEDICO".equals(rolSidebar)) { %>
                <a class="<%= "pacientes".equals(currentPage) ? "active" : "" %>" href="<%=request.getContextPath()%>/pacientes">Pacientes</a>
            <% } %>

            <% if ("ADMIN".equals(rolSidebar) || "RECEPCION".equals(rolSidebar) || "MEDICO".equals(rolSidebar)) { %>
                <a class="<%= "medicos".equals(currentPage) ? "active" : "" %>" href="<%=request.getContextPath()%>/medicos">Medicos</a>
                <a class="<%= "citas".equals(currentPage) ? "active" : "" %>" href="<%=request.getContextPath()%>/citas">Citas</a>
            <% } %>

            <% if ("ADMIN".equals(rolSidebar) || "TRABAJO_SOCIAL".equals(rolSidebar)) { %>
                <a class="<%= "donaciones".equals(currentPage) ? "active" : "" %>" href="<%=request.getContextPath()%>/donaciones">Donaciones</a>
                <a class="<%= "apoyos".equals(currentPage) ? "active" : "" %>" href="<%=request.getContextPath()%>/apoyos">Apoyo Social</a>
            <% } %>

            <% if ("ADMIN".equals(rolSidebar)) { %>
                <a class="<%= "usuarios".equals(currentPage) ? "active" : "" %>" href="<%=request.getContextPath()%>/usuarios">Usuarios</a>
            <% } %>
        </nav>

        <div class="sidebar-footer">
            <a class="logout-link" href="<%=request.getContextPath()%>/logout">Cerrar Sesion</a>
        </div>
    </aside>

    <main class="content-area">