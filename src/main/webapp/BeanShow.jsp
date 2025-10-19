<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Affichage Bean Agence</title>

</head>
<body>
<div class="container">
    <h1>Affichage du Bean Agence</h1>

    <%
        beans.agence agence = (beans.agence) session.getAttribute("agence");

        if (agence != null) {
    %>
    <div class="info-box">
        <h3 class="success">✓ Bean récupéré avec succès depuis la session</h3>
        <p>Le bean "Agence" existe dans la session et contient les informations suivantes :</p>
    </div>

    <div class="info-box">
        <h3>Détails de l'Agence</h3>

        <div class="info-item">
            <span class="label">Nom de l'agence :</span>
            <span class="value"><%= agence.getNom() %></span>
        </div>

        <div class="info-item">
            <span class="label">Ville :</span>
            <span class="value"><%= agence.getVille() %></span>
        </div>

        <div class="info-item">
            <span class="label">Code Postal :</span>
            <span class="value"><%= agence.getCodePostal() %></span>
        </div>

        <div class="info-item">
            <span class="label">toString() :</span>
            <span class="value"><%= agence.toString() %></span>
        </div>
    </div>
    <%
    } else {
    %>
    <div class="error-box">
        <h3>✗ Bean non trouvé dans la session</h3>
        <p>Le bean "Agence" n'existe pas dans la session.</p>
        <p>Veuillez d'abord initialiser le bean en visitant la page beanInit.jsp</p>
    </div>
    <%
        }
    %>

    <div class="button-group">
        <a href="beanInit.jsp">Initialiser le Bean</a>
        <button onclick="location.reload()">Actualiser</button>
    </div>
</div>
</body>
</html>