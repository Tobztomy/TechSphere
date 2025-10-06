<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.mvc.beans.EventBean" %>
    <%@ page import="com.mvc.dao.EventDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    int eventId = Integer.parseInt(request.getParameter("eventId"));
    EventBean eventBean = new EventBean();
    eventBean.setEventId(eventId);

    boolean flag = EventDAO.deleteEventById(eventBean);

    if (flag) {
        response.sendRedirect("events.jsp");  // Success
    } else {
        response.sendRedirect("error.html"); // Failure
    }
%>
</body>
</html>