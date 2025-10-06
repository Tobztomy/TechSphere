<%@ include file="header.jsp" %>
<%@ page import="java.util.*" %>
<%@ page import="com.mvc.beans.EventBean" %>
<%@ page import="com.mvc.dao.EventDAO" %>

<style>
    
    .event-container {
    width: 90%;
    margin: 100px auto 40px auto; 
    background: #fff;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
}
    body { font-family: Arial; margin: 20px; color:black; }
    .event-card { border: 1px solid #ccc; padding: 15px; margin-bottom: 20px; border-radius: 8px; }
    .closed { color: red; font-weight: bold; }

    .event-container h1 {
        text-align: left;
        margin-bottom: 20px;
        font-size: 28px;
        color: #333;
    }

    .event-container a {
        display: inline-block;
        margin-bottom: 20px;
        background: #007bff;
        color: #fff;
        padding: 8px 15px;
        border-radius: 5px;
        text-decoration: none;
    }

    .event-container a:hover {
        background: #0056b3;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        text-align: center;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 10px;
    }

    th {
        background-color: #f8f9fa;
        font-weight: bold;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    img {
        border-radius: 5px;
    }

    .action-links {
    display: inline-block;
    background: #007bff;
    color: #fff;
    padding: 8px 15px;
    border-radius: 5px;
    border: none;
    cursor: pointer;
    font-size: 14px;
}

.action-links:hover {
    background: #0056b3;
}
</style>

<div class="event-container">

<h2>Available Events</h2>

<%
    List<EventBean> events = EventDAO.getAllEvents();
    for (EventBean event : events) {
        int totalSlots = event.getEventTotalSlots();
        int registeredCount = EventDAO.getParticipantCount(event.getEventId());
        int remaining = totalSlots - registeredCount;
%>

<div class="event-card">
    <h3><%= event.getEventName() %></h3>
    <% if(event.getEventImage() != null && !event.getEventImage().trim().isEmpty()) { %>
        <img src="<%=event.getEventImage()%>" alt="Event Image" width="200" height="200">
    <% } else { %>
        <p>No Image</p>
    <% } %>
    <p>Category: <%= event.getEventCategory() %></p>
    <p>Status: <%= event.getEventStatus() %></p>
    <p>Total Slots: <%= totalSlots %></p>
    <p>Registered: <%= registeredCount %></p>
    <p>Remaining: <%= remaining %></p>
    
    <% if (remaining > 0 && "Active".equalsIgnoreCase(event.getEventStatus())) { %>
        <!-- Redirect to register.jsp -->
        <form action="Participant.jsp" method="get">
            <input type="hidden" name="eventId" value="<%= event.getEventId() %>" />
            <input type="submit" value="Register Participant" class="action-links" />
        </form>
    <% } else { %>
        <p class="closed">Registration Closed</p>
    <% } %>
    
 <!-- View participants -->
	<form action="ParticipantView.jsp" method="get" style="margin-top:10px;">
	    <input type="hidden" name="eventId" value="<%= event.getEventId() %>" />
	    <input type="submit" value="View Participants" class="action-links"/>
	</form>

    <!-- PDF Download -->
    <form action="EventReportServlet" method="get" style="margin-top:10px;">
        <input type="hidden" name="eventId" value="<%= event.getEventId() %>" />
        <input type="submit" value="Download Event Report (PDF)" class="action-links" />
    </form>

</div>

<% } %>
</div>
