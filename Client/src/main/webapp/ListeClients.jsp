<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="ilcs.DatabaseConnection" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des Clients</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white text-center">
            <h2>Liste des Clients</h2>
        </div>
        <div class="card-body">
            <div class="d-flex mb-3">
                <form class="d-flex" method="get">
                    <input type="text" name="search" class="form-control me-2" placeholder="Rechercher par nom">
                    <button type="submit" class="btn btn-primary">Chercher</button>
                </form>
                <a href="ajouterClient.jsp" class="btn btn-success ms-3">+ Ajouter un client</a>
            </div>
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Âge</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        String search = request.getParameter("search");
                        String sql = "SELECT * FROM clients";
                        if (search != null && !search.trim().isEmpty()) {
                            sql += " WHERE nom LIKE ?";
                        }
                        try (Connection con = DatabaseConnection.getConnection();
                             PreparedStatement pst = con.prepareStatement(sql)) {
                            if (search != null && !search.trim().isEmpty()) {
                                pst.setString(1, "%" + search + "%");
                            }
                            ResultSet rs = pst.executeQuery();
                            boolean hasData = false;
                            while (rs.next()) {
                                hasData = true;
                    %>
                                <tr>
                                    <td><%= rs.getInt("id") %></td>
                                    <td><%= rs.getString("nom") %></td>
                                    <td><%= rs.getString("prenom") %></td>
                                    <td><%= rs.getInt("age") %></td>
                                    <td>
                                        <a href="modifierClient.jsp?id=<%= rs.getInt("id") %>" class="btn btn-warning btn-sm">Modifier</a>
                                        <a href="supprimerClient.jsp?id=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm" onclick="return confirmerSuppression(<%= rs.getInt("id") %>);">Supprimer</a>
                              </td>
                                </tr>
                    <%
                            }
                            if (!hasData) {
                    %>
                                <tr>
                                    <td colspan="5" class="text-center text-muted">Aucun client trouvé.</td>
                                </tr>
                    <%
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='5' class='text-danger'>Erreur : " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>
<script>
function confirmerSuppression(id) {
    return confirm("Voulez-vous vraiment supprimer le client avec l'ID " + id + " ?");
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
