<%-- 
    Document   : calcjsp
    Created on : 10/03/2026, 4:34:00 p. m.
    Author     : Santiago Parra
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h2>Calculadora</h2>
        
        <form action="calcservlet" method="POST">
            
        <input type="number" name="num1" required>
            <br>
        <input type="number" name="num2">
            <br>
            
         <select name="operacion">
        <option value="sumar">Sumar</option>
        <option value="restar">Restar</option>
        <option value="multiplicar">Multiplicar</option>
        <option value="dividir">Dividir</option>
        <option value="modulo">Módulo</option>
        <option value="cuadrado">Elevar al cuadrado</option>
         </select>
            <br>
            <input type="submit" value="Calcular"> 
                
            <%
    if(request.getAttribute("resultado") != null){
            %>
            <h3>Resultado: <%= request.getAttribute("resultado") %></h3>
            <%
            }
            %>
        </form>
    </body>
</html>
