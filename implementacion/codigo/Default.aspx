<%@ Page Language="C#" %>
<html><body style="font-family:Segoe UI">
<h1>Portal Académico UPT</h1>
<p>Usuario: <%= User.Identity.Name %></p>
<p>Atendido por: <b><%= Environment.MachineName %></b></p>
<% if (User.IsInRole(@"UPT\GG_Docentes")) { %>
 <h2>Panel docente</h2><p>Registro de notas del curso.</p>
<% } else if (User.IsInRole(@"UPT\GG_Alumnos")) { %>
 <h2>Mis notas</h2><p>Unidad I: 15 · Unidad II: 17</p>
<% } else { %>
 <p>No pertenece a ningún grupo del portal.</p>
<% } %>
</body></html>
