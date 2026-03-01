<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Respuesta</title>
</head>
<body>

<jsp:useBean id="mybean" scope="session" class="org.mypackage.hello.NameHandler" />
<jsp:setProperty name="mybean" property="name" />
<jsp:setProperty name="mybean" property="birthDate" />

<jsp:useBean id="clock" class="java.util.Date" />

<%
    java.util.Calendar cal = java.util.Calendar.getInstance();
    cal.setTime(clock);
    int hour = cal.get(java.util.Calendar.HOUR_OF_DAY);
    request.setAttribute("hour", hour);
%>

<c:choose>
    <c:when test="${hour < 12}">
        <h2>Buenos días</h2>
    </c:when>
    <c:when test="${hour >= 12 && hour < 18}">
        <h2>Buenas tardes</h2>
    </c:when>
    <c:otherwise>
        <h2>Buenas noches</h2>
    </c:otherwise>
</c:choose>

<h1>
    Hola, <jsp:getProperty name="mybean" property="name" />!
</h1>

<h2>
    Tu edad es: <jsp:getProperty name="mybean" property="age" /> años.
</h2>

</body>
</html>