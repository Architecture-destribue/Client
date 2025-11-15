<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="ilcs.DatabaseConnection" %>
<%@ page import="java.sql.*" %>
<%
    String idParam = request.getParameter("id");
    if(request.getMethod().equalsIgnoreCase("POST")) {
        String id = request.getParameter("id");
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String age = request.getParameter("age");
        try(Connection con = DatabaseConnection.getConnection()) {
            PreparedStatement pst = con.prepareStatement(
                "UPDATE clients SET nom=?, prenom=?, age=? WHERE id=?"
            );
            pst.setString(1, nom);
            pst.setString(2, prenom);
            pst.setInt(3, Integer.parseInt(age));
            pst.setInt(4, Integer.parseInt(id));
            pst.executeUpdate();
            response.sendRedirect("ListeClients.jsp");
            return;
        } catch(Exception e) {
            out.println("Erreur modification : " + e.getMessage());
        }
    }
    String nom="", prenom="", age="";
    if(idParam != null) {
        try(Connection con = DatabaseConnection.getConnection()) {
            PreparedStatement pst = con.prepareStatement("SELECT * FROM clients WHERE id=?");
            pst.setInt(1, Integer.parseInt(idParam));
            ResultSet rs = pst.executeQuery();
            if(rs.next()) {
                nom = rs.getString("nom");
                prenom = rs.getString("prenom");
                age = String.valueOf(rs.getInt("age"));
            } else {
                out.println("Client introuvable !");
            }
        } catch(Exception e) {
            out.println("Erreur : " + e.getMessage());
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier Client</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white">
            <h2 class="mb-0">Modifier le client</h2>
        </div>
        <div class="card-body">
            <form method="post">
                <input type="hidden" name="id" value="<%= idParam %>">
                <div class="mb-3">
                    <label class="form-label">Nom :</label>
                    <input type="text" name="nom" class="form-control" value="<%= nom %>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Prénom :</label>
                    <input type="text" name="prenom" class="form-control" value="<%= prenom %>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Âge :</label>
                    <input type="number" name="age" class="form-control" value="<%= age %>" required>
                </div>
                <button type="submit" class="btn btn-success">Enregistrer les modifications</button>
                <a href="ListeClients.jsp" class="btn btn-secondary ms-2">Annuler</a>
            </form>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>