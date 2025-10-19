<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.*, java.util.Properties" %>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    Properties props = new Properties();
    try {
        String path = application.getRealPath("/authentication.properties");
        FileInputStream fis = new FileInputStream(path);
        props.load(fis);
        fis.close();

        String storedPassword = props.getProperty(username);

        if (storedPassword != null && storedPassword.equals(password)) {
            session.setAttribute("username", username);
            response.sendRedirect("succes.jsp");
        } else {
            response.sendRedirect("erreur.jsp");
        }
    } catch (Exception e) {
        out.println("Erreur : " + e.getMessage());
        response.sendRedirect("erreur.jsp");
    }
%>