<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.dao.ParticipantDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    int participantId = Integer.parseInt(request.getParameter("participantId"));
    int eventId = Integer.parseInt(request.getParameter("eventId"));

    boolean deleted = ParticipantDAO.deleteParticipant(participantId);

    if (deleted) {
        response.sendRedirect("ParticipantView.jsp?eventId=" + eventId);
    } else {
        out.println("<p style='color:red;'>Failed to delete participant.</p>");
    }
%>
</body>
</html>