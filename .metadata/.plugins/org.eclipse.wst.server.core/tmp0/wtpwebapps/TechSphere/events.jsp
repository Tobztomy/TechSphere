<%@ include file="header.jsp" %>

<%@ page import="com.mvc.beans.EventBean" %>
<%@ page import="com.mvc.dao.EventDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>

<%
List<EventBean> eventList = EventDAO.getAllEvents();
int i = 1;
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
    <h1>Events</h1>
    <a href="EventAdd.jsp">+ New Event</a>

    <table>
        <tr>
            <th>SL. No</th>
            <th>Image</th> 
            <th>Event Name</th>
            <th>Category</th>
            <th>Status</th>
            <th>Total Slots</th>         
            <th>Action</th>
        </tr>
        <%
        for (EventBean ev : eventList){
        %>
            <tr>
                <td><%=i%></td>
                <td>
                    <% if(ev.getEventImage() != null && !ev.getEventImage().trim().isEmpty()) { %>
                        <img src="<%=ev.getEventImage()%>" alt="Event Image" width="100" height="80">
                    <% } else { %>
                        No Image
                    <% } %>
                </td>
                <td><%=ev.getEventName()%></td>
                <td><%=ev.getEventCategory()%></td>
                <td><%=ev.getEventStatus()%></td>
                <td><%=ev.getEventTotalSlots()%></td>
                <td class="action-links">
                    <a href="EventEdit.jsp?eventId=<%=ev.getEventId()%>">Edit</a> |
                    <a href="EventDelete.jsp?eventId=<%=ev.getEventId()%>" 
                       onclick="return confirm('Are you sure you want to delete this event?');">Delete</a>
                </td>
            </tr>
        <%
            i++;		
        }
        %>
    </table>
</div>

<%@ include file="footer.html" %>
