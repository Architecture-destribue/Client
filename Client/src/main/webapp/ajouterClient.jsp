<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="ilcs.DatabaseConnection" %>
<%@ page import="java.sql.*" %>
<%
    if(request.getMethod().equalsIgnoreCase("POST")) {
        String id = request.getParameter("id");
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String age = request.getParameter("age");
        try (Connection con = DatabaseConnection.getConnection()) {
            PreparedStatement pst = con.prepareStatement(
                "INSERT INTO clients(id, nom, prenom, age) VALUES (?, ?, ?, ?)"
            );
            pst.setInt(1, Integer.parseInt(id));
            pst.setString(2, nom);
            pst.setString(3, prenom);
            pst.setInt(4, Integer.parseInt(age));
            pst.executeUpdate();
            response.sendRedirect("ListeClients.jsp");
            return;
        } catch(Exception e) {
            out.println("Erreur ajout : " + e.getMessage());
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter Client</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white">
            <h2 class="mb-0">Ajouter un nouveau client</h2>
        </div>
        <div class="card-body">
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">ID :</label>
                    <input type="number" name="id" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Nom :</label>
                    <input type="text" name="nom" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Prénom :</label>
                    <input type="text" name="prenom" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Âge :</label>
                    <input type="number" name="age" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-success">Ajouter</button>
                <a href="ListeClients.jsp" class="btn btn-secondary ms-2">Retour à la liste</a>
            </form>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>