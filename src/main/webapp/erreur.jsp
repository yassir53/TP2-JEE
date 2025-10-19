<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Erreur d'authentification</title>

</head>
<body>
<div class="error-container">
    <div class="error-icon">✗</div>
    <h1>Échec d'authentification</h1>
    <p>Le nom d'utilisateur ou le mot de passe est incorrect.</p>
    <p>Veuillez réessayer.</p>

    <form action="login.jsp" method="get">
        <button type="submit">Retour à la page de connexion</button>
    </form>
</div>
</body>
</html>