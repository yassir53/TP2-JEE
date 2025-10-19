<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="Header.jspf" %>



<div class="content">
    <h1 class="page-title">Page 2 - Démonstration du Compteur</h1>

    <div class="counter-display">
        <h2 style="margin: 0;">Compteur Global</h2>
        <div class="counter-number"><%= count %></div>
        <p>Nombre total de chargements de pages</p>
    </div>



    <div class="card">
        <h2>Test du Compteur</h2>
        <p>Essayez les actions suivantes pour voir le compteur évoluer :</p>

        <div style="text-align: center; margin-top: 20px;">
            <a href="page1.jsp" class="button">← Retour à la Page 1</a>
            <a href="page2.jsp" class="button">Recharger la Page 2 </a>
        </div>

        <p style="text-align: center; margin-top: 20px; color: #666;">
            À chaque clic, le compteur augmentera de 1
        </p>
    </div>


</div>

<!-- Inclusion du footer -->
<%@ include file="Footer.jspf" %>