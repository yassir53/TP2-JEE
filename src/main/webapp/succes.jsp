<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Succès</title>

</head>
<body>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="success-container">
    <div class="success-icon">✓</div>
    <h1>Authentification Réussie !</h1>
    <p>Bienvenue sur votre espace personnel</p>

    <div class="user-info">
        <strong>Utilisateur :</strong> <%= username %>
    </div>

    <form action="logout.jsp" method="post">
        <button type="submit">Se déconnecter</button>
    </form>
</div>
</body>
</html>