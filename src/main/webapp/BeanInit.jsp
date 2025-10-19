<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<jsp:useBean id="agence" class="beans.agence" scope="session"/>

<jsp:setProperty name="agence" property="*"/>

<%
    response.sendRedirect("BeanShow.jsp");

    return;
%>