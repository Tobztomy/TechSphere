<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.mvc.beans.ParticipantBean" %>
<%@ page import="com.mvc.dao.ParticipantDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    // Read form parameters
    String name = request.getParameter("participantName");
    String college = request.getParameter("participantCollege");
    String department = request.getParameter("participantDepartment");
    String phone = request.getParameter("participantPhone");
    String email = request.getParameter("participantEmail");
    String eventIdStr = request.getParameter("eventId");


    int eventId = Integer.parseInt(eventIdStr);

    // Create participant bean
    ParticipantBean participant = new ParticipantBean();
    participant.setParticipantName(name);
    participant.setParticipantCollege(college);
    participant.setParticipantDepartment(department);
    participant.setParticipantPhone(phone);
    participant.setParticipantEmail(email);
    participant.setEventId(eventId);

    boolean result = ParticipantDAO.insertParticipant(participant);

    if (result) {
%>
        <h3 style="color:green;"> Participant registered successfully!</h3>
        <a href="ParticipantView.jsp?eventId=<%=eventId%>">View Participants</a><br>      
<%
    } else {
%>
        <h3 style="color:red;">Failed to register participant. Please try again.</h3>
        <a href="ParticipantEvent.jsp?eventId=<%=eventId%>">Back to Registration</a>
<%
    }
%>
</body>
</html>