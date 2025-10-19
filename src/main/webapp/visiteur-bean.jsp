<%@ page import="java.util.Set" %>
<%@ page import="java.util.HashSet" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<jsp:useBean scope="application" id="users" class="com.example.demo1.Internaute" />

<jsp:setProperty name="users" property="name" param="nom" />

<h1>Internautes:</h1>
<ul>
    <jsp:getProperty name="users" property="names"/>
</ul>
</body>
</html>