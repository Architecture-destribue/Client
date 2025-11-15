<%@ page import="java.sql.*" %>
<%@ page import="ilcs.DatabaseConnection" %>
<%
    String id = request.getParameter("id");

    if (id != null) {
        try (Connection con = DatabaseConnection.getConnection()) {
            PreparedStatement pst = con.prepareStatement("DELETE FROM clients WHERE id = ?");
            pst.setInt(1, Integer.parseInt(id));
            pst.executeUpdate();
            response.sendRedirect("ListeClients.jsp");
            return;
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Erreur suppression : " + e.getMessage() + "</h3>");
        }
    } else {
        out.println("<h3 style='color:red;'>Aucun ID fourni pour la suppression.</h3>");
    }
%>
