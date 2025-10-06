<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.mvc.dao.SlotDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    int slotId = Integer.parseInt(request.getParameter("slotId"));

    boolean flag = SlotDAO.deleteSlot(slotId);

    if (flag) {
        response.sendRedirect("SlotList.jsp");   
    } else {
        response.sendRedirect("error.html");      }
%>
</body>
</html>