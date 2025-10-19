<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Visiteurs - Scriptlet</title>
</head>
<body>
<h1>Liste des visiteurs</h1>

<%
    String nom = request.getParameter("nom");

    ArrayList<String> visiteurs = (ArrayList<String>) session.getAttribute("visiteurs");

    if (visiteurs == null) {
        visiteurs = new ArrayList<String>();
        session.setAttribute("visiteurs", visiteurs);
    }

    if (nom != null && !nom.trim().isEmpty() && !visiteurs.contains(nom)) {
        visiteurs.add(nom);
    }
%>

<h2>Visiteurs enregistrés :</h2>
<ul>
    <%
        for (String v : visiteurs) {
            out.println("<li>" + v + "</li>");
        }
    %>
</ul>

<p>Nombre total de visiteurs : <%= visiteurs.size() %></p>

<hr>
<form method="get">
    <label>Ajouter un visiteur : </label>
    <input type="text" name="nom" required>
    <button type="submit">Ajouter</button>
</form>
</body>
</html>