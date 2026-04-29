<%@page import="negocio.Aguinaldo"%>
<%@page import="modelo.Salario"%>
<%@page import="modelo.Empleado"%>
<%@page import="dao.SalarioDAO"%>
<%@page import="dao.EmpleadoDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    EmpleadoDAO empDao = new EmpleadoDAO();
    SalarioDAO salDao = new SalarioDAO();
    Aguinaldo agui = new Aguinaldo();

    ArrayList<Empleado> empleados = new ArrayList<>();
    ArrayList<Salario> salarios = new ArrayList<>();

    String mensaje = "";
    double total = 0;

    int id = 0;
    int anio = 2025;

    try {
        empleados = empDao.listar();

        if (request.getParameter("btnCalcular") != null) {
            id = Integer.parseInt(request.getParameter("id"));
            anio = Integer.parseInt(request.getParameter("anio"));

            salarios = salDao.buscarSalarios(id, anio);

            if (salarios.isEmpty()) {
                mensaje = "No hay salarios registrados para el período seleccionado.";
            } else {
                total = agui.calcular(salarios);
            }
        }

    } catch (Exception e) {
        mensaje = "Ocurrió un error: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cálculo de Aguinaldo</title>
    <link rel="stylesheet" href="css/estilo.css">
</head>
<body>

    <div class="contenedor">

        <h1>Cálculo de Aguinaldo</h1>

        <form method="post" action="index.jsp">

            <label>Empleado</label>
            <select name="id" required>
                <option value="">Seleccione</option>

                <% for (Empleado emp : empleados) { %>
                    <option value="<%= emp.getId() %>"
                        <%= emp.getId() == id ? "selected" : "" %>>
                        <%= emp.getNombre() %> <%= emp.getApellido() %>
                    </option>
                <% } %>

            </select>

            <label>Año</label>
            <input type="number" name="anio" value="<%= anio %>" required>

            <button type="submit" name="btnCalcular">Calcular</button>

        </form>

        <% if (!mensaje.equals("")) { %>
            <p class="mensaje"><%= mensaje %></p>
        <% } %>

        <% if (!salarios.isEmpty()) { %>

            <h2>Salarios consultados</h2>

            <table>
                <thead>
                    <tr>
                        <th>Año</th>
                        <th>Mes</th>
                        <th>Salario bruto</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (Salario sal : salarios) { %>
                        <tr>
                            <td><%= sal.getAnio() %></td>
                            <td><%= sal.getMes() %></td>
                            <td>₡<%= String.format("%,.2f", sal.getMonto()) %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>

            <div class="resultado">
                Aguinaldo calculado: ₡<%= String.format("%,.2f", total) %>
            </div>

        <% } %>

    </div>

</body>
</html>