<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="Header.jspf" %>



<div class="content">
    <h1 class="page-title">Page 1 - Bienvenue</h1>

    <div class="card">
        <div class="info-box">
            <h3>Compteur de visites</h3>
            <p>Le compteur est défini dans <strong>header.jspf</strong> et est incrémenté à chaque chargement de page.</p>
            <p>Valeur actuelle du compteur : <span class="highlight"><%= count %></span></p>
        </div>


    </div>

    <div class="stats">
        <div class="stat-card">
            <div class="stat-label">Visites</div>
            <div class="stat-number"><%= count %></div>
        </div>

    </div>

    <div class="card">
        <h2>Navigation</h2>
        <p>Testez le compteur en naviguant entre les pages :</p>
        <div style="text-align: center; margin-top: 20px;">
            <a href="page2.jsp" class="button">Aller à la Page 2 →</a>
            <a href="page1.jsp" class="button">Recharger la Page 1 </a>
        </div>
    </div>


</div>

<%@ include file="Footer.jspf" %>