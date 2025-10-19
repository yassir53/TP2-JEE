<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forward Target</title>

</head>
<body>
<%
    System.out.println("==========================================");
    System.out.println("Dans ForwardTarget.jsp");
    System.out.println("Forward réussi !");
    System.out.println("==========================================");
%>

<div class="container">
    <h1>✓ Page Cible - Forward Réussi</h1>

    <div class="info-box">
        <h3>Informations sur le Forward</h3>
        <p>Cette page a été atteinte via <code>&lt;jsp:forward&gt;</code></p>

        <div class="param">
            <strong>Message reçu :</strong> <%= request.getParameter("message") %>
        </div>

        <div class="param">
            <strong>Source :</strong> <%= request.getParameter("source") %>
        </div>
    </div>

    <div class="observation">
        <h3>📝 Observations importantes :</h3>
        <ol>
            <li><strong>Barre d'URL :</strong> Reste sur <code>ForwardSource.jsp</code> (pas de redirection côté client)</li>
            <li><strong>Traces console :</strong>
                <ul>
                    <li>✓ Message AVANT le forward apparaît</li>
                    <li>✗ Message APRÈS le forward n'apparaît PAS</li>
                    <li>✓ Message de ForwardTarget apparaît</li>
                </ul>
            </li>
            <li><strong>Code HTML produit :</strong> Uniquement celui de ForwardTarget.jsp</li>
            <li><strong>Code Java généré :</strong> Le compilateur JSP génère un <code>return;</code> après le forward</li>
        </ol>
    </div>

    <div class="info-box">
        <h3>Différence Forward vs Redirect :</h3>
        <ul>
            <li><strong>forward :</strong> Côté serveur, URL ne change pas, une seule requête</li>
            <li><strong>redirect :</strong> Côté client, URL change, deux requêtes</li>
        </ul>
    </div>
</div>
</body>