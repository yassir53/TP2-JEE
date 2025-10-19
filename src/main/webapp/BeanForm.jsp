<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bean Agence - Formulaire & Affichage</title>

</head>
<body>
<div class="container">
    <h1>Gestion du Bean Agence (Page Unique)</h1>

    <%
        String nomAgence = request.getParameter("nom");
        boolean formSubmitted = (nomAgence != null && !nomAgence.isEmpty());
    %>

    <h2>1. Saisie des Informations</h2>
    <form action="BeanInit.jsp" method="post">

        <div class="form-group">
            <label for="nom">Nom de l'agence :</label>
            <input type="text" id="nom" name="nom" value="<%= formSubmitted ? nomAgence : "" %>" required>
        </div>

        <div class="form-group">
            <label for="ville">Ville :</label>
            <input type="text" id="ville" name="ville" value="<%= formSubmitted ? request.getParameter("ville") : "" %>" required>
        </div>

        <div class="form-group">
            <label for="codePostal">Code Postal :</label>
            <input type="text" id="codePostal" name="codePostal" value="<%= formSubmitted ? request.getParameter("codePostal") : "" %>" required>
        </div>

        <button type="submit">Créer/Mettre à jour le Bean</button>
    </form>

    <%
        if (formSubmitted) {
    %>

    <jsp:useBean id="agence" class="beans.agence" scope="session"/>

    <jsp:setProperty name="agence" property="*"/>

    <h2>2. Résultat de l'Initialisation</h2>
    <div class="result-box">
        <h3>✓ Le Bean a été mis à jour avec ces données :</h3>

        <div class="info-item">
            <span class="label">Nom de l'agence :</span>
            <span class="value"><jsp:getProperty name="agence" property="nom"/></span>
        </div>

        <div class="info-item">
            <span class="label">Ville :</span>
            <span class="value"><jsp:getProperty name="agence" property="ville"/></span>
        </div>

        <div class="info-item">
            <span class="label">Code Postal :</span>
            <span class="value"><jsp:getProperty name="agence" property="codePostal"/></span>
        </div>

    </div>
    <% } %>

</div>
</body>
</html>