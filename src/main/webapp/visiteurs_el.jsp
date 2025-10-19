<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://jakarta.ee/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://jakarta.ee/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des Visiteurs (EL)</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 40px auto; padding: 20px; border: 1px solid #ccc; border-radius: 8px; }
        h1 { color: #2c3e50; }
        ul { list-style: disc; margin-left: 20px; }
        li { margin-bottom: 5px; }
        .info { background: #ecf0f1; padding: 10px; border-radius: 4px; margin-top: 20px; }
        form { margin-top: 20px; padding: 15px; border: 1px dashed #ccc; border-radius: 4px; }
    </style>
</head>
<body>
<h1>Internautes Visiteurs (Session)</h1>

<%--
    BLOC DE LOGIQUE JAVA (Scriptlet) :
    1. Récupère la liste "visiteurs" depuis la session.
    2. Si elle n'existe pas, la crée et la met en session.
    3. Récupère le nom de l'internaute depuis le paramètre d'URL (param.nom).
    4. Ajoute le nom à la liste s'il est nouveau et non vide.

    NOTE: On utilise le cast non vérifié (@SuppressWarnings) pour travailler avec la liste générique.
--%>
<%
    // Suppression de l'avertissement de cast non vérifié
    @SuppressWarnings("unchecked")
    java.util.ArrayList<String> visiteurs =
            (java.util.ArrayList<String>) session.getAttribute("visiteurs");

    // 2. Initialisation si la liste n'existe pas
    if (visiteurs == null) {
        visiteurs = new java.util.ArrayList<String>();
        session.setAttribute("visiteurs", visiteurs);
    }

    // 3. Récupère le nom (fourni en URL)
    String nom = request.getParameter("nom");

    // 4. Ajout conditionnel à la liste
    if (nom != null && !nom.trim().isEmpty() && !visiteurs.contains(nom)) {
        visiteurs.add(nom);
    }
%>

<h2>Liste des internautes :</h2>

<c:choose>
    <c:when test="${fn:length(visiteurs) eq 0}">
        <p>Aucun visiteur n'a encore été enregistré dans cette session.</p>
    </c:when>
    <c:otherwise>
        <ul>
                <%-- Utilisation de JSTL <c:forEach> et de l'Expression Language (EL) --%>
            <c:forEach var="visiteur" items="${visiteurs}">
                <li>${visiteur}</li>
            </c:forEach>
        </ul>
    </c:otherwise>
</c:choose>

<div class="info">
    <%-- Utilisation de la fonction JSTL fn:length pour obtenir la taille --%>
    <p><strong>Nombre total d'internautes (dans cette session) :</strong> ${fn:length(visiteurs)}</p>

    <%-- Récupération du paramètre "nom" via l'objet implicite 'param' de l'EL --%>
    <p><strong>Dernier nom ajouté (via URL) :</strong> ${param.nom}</p>
</div>

<form method="get">
    <p>Tester l'ajout d'un nom :</p>
    <label for="nomInput">Nom à ajouter :</label>
    <input type="text" id="nomInput" name="nom" required>
    <button type="submit">Ajouter & Recharger</button>
</form>
</body>
</html>