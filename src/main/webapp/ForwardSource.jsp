<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forward Source</title>
</head>
<body>
<h1>Page Source - Avant Forward</h1>

<%
    System.out.println("==========================================");
    System.out.println("AVANT <jsp:forward> dans ForwardSource.jsp");
    System.out.println("Ce message apparaît dans la console");
    System.out.println("==========================================");
%>

<p>Ce HTML est défini AVANT le tag jsp:forward</p>
<p>Il ne sera PAS affiché dans le navigateur !</p>

<jsp:forward page="ForwardTarget.jsp">
    <jsp:param name="message" value="Données transmises via forward"/>
    <jsp:param name="source" value="ForwardSource.jsp"/>
</jsp:forward>

<%
    System.out.println("==========================================");
    System.out.println("APRÈS <jsp:forward> dans ForwardSource.jsp");
    System.out.println("Ce message n'apparaîtra JAMAIS dans la console");
    System.out.println("==========================================");
%>

<p>Ce HTML est défini APRÈS le tag jsp:forward</p>
<p>Il ne sera JAMAIS affiché ni exécuté !</p>
</body>
</html>