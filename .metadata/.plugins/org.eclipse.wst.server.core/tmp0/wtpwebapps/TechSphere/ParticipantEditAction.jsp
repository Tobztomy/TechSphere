<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beans.ParticipantBean" %>
<%@ page import="com.mvc.dao.ParticipantDAO" %>

<%
    int participantId = Integer.parseInt(request.getParameter("participantId"));
    int eventId = Integer.parseInt(request.getParameter("eventId"));
    String name = request.getParameter("participantName");
    String college = request.getParameter("participantCollege");
    String department = request.getParameter("participantDepartment");
    String phone = request.getParameter("participantPhone");
    String email = request.getParameter("participantEmail");

    ParticipantBean participant = new ParticipantBean();
    participant.setParticipantId(participantId);
    participant.setEventId(eventId);
    participant.setParticipantName(name);
    participant.setParticipantCollege(college);
    participant.setParticipantDepartment(department);
    participant.setParticipantPhone(phone);
    participant.setParticipantEmail(email);

    boolean updated = ParticipantDAO.updateParticipant(participant);

    if(updated){
        response.sendRedirect("ParticipantView.jsp?eventId=" + eventId);
    } else {
        out.println("<p style='color:red;'>Failed to update participant.</p>");
    }
%>
