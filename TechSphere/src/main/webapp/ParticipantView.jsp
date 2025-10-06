<%@ include file="header.jsp" %>
<%@ page import="com.mvc.beans.ParticipantBean" %>
<%@ page import="com.mvc.beans.EventBean" %>
<%@ page import="com.mvc.dao.ParticipantDAO" %>
<%@ page import="com.mvc.dao.EventDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%
    String eventIdStr = request.getParameter("eventId");
    List<ParticipantBean> participantList = new ArrayList<>();
    EventBean event = null;

    if (eventIdStr != null && !eventIdStr.isEmpty()) {
        int eventId = Integer.parseInt(eventIdStr);

        // Fetch all participants
        List<ParticipantBean> allParticipants = ParticipantDAO.getAllParticipants();
        for (ParticipantBean p : allParticipants) {
            if (p.getEventId() == eventId) {
                participantList.add(p);
            }
        }

        // Fetch event name
        EventBean eBean = new EventBean();
        eBean.setEventId(eventId);
        event = EventDAO.fetchEventById(eBean);
    }
%>
<style>
    
    .event-container {
    width: 90%;
    margin: 100px auto 40px auto; 
    background: #fff;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
}
    body { color:black; }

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

    .action-links a {
        margin: 0 5px;
        color: white;
        text-decoration: none;
    }

    .action-links a:hover {
        text-decoration: underline;
    }
</style>

<div class="event-container">
<h1>Participants <%= (event != null) ? "for: " + event.getEventName() : "" %></h1>
<a href="ParticipantEvent.jsp">Back to Events</a>
<br><br>

<table>
    <tr>
        <th>SL. No</th>
        <th>Name</th>
        <th>College</th>
        <th>Department</th>
        <th>Phone</th>
        <th>Email</th>
        <th>Action</th>
    </tr>

    <%
        int i = 1;
        for (ParticipantBean participant : participantList) {
    %>
    <tr>
        <td><%= i %></td>
        <td><%= participant.getParticipantName() %></td>
        <td><%= participant.getParticipantCollege() %></td>
        <td><%= participant.getParticipantDepartment() %></td>
        <td><%= participant.getParticipantPhone() %></td>
        <td><%= participant.getParticipantEmail() %></td>
        <td>
            <a href="ParticipantEdit.jsp?participantId=<%= participant.getParticipantId() %>">Edit</a>
            <a href="ParticipantDelete.jsp?participantId=<%= participant.getParticipantId() %>&eventId=<%= participant.getEventId() %>">Delete</a>
        </td>
    </tr>
    <%
            i++;
        }
        if (participantList.isEmpty()) {
    %>
    <tr>
        <td colspan="7" style="text-align:center;">No participants found.</td>
    </tr>
    <% } %>
</table>

</div>
<%@ include file="footer.html" %>