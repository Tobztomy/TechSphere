<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    <%@ page import="com.mvc.beans.EventBean" %>
    <%@ page import="com.mvc.dao.EventDAO" %>
    <%@ page import="java.util.List" %>
    <%@ page import="java.util.ArrayList" %>
<%
List<EventBean> eventList = EventDAO.getAllEvents();
int i = 1;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<div>
    <h1>Events</h1>
    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>SL. No</th>
            <th>Event Name</th>
            <th>Category</th>
            <th>Co-ordinator</th>
            <th>Status</th>
            <th>Total Slots</th>
            <th>Action</th>
        </tr>
        <%
        for (EventBean event : eventList) {
        %>
        <tr>
            <td><%= i %></td>
            <td><%= event.getEventName() %></td>
            <td><%= event.getEventCategory() %></td>
            <td><%= event.getEventStatus() %></td>
            <td><%= event.getEventTotalSlots() %></td>
            <td>
                <a href="EventEdit.jsp?eventId=<%=event.getEventId()%>">Edit</a> |
                <a href="EventDelete.jsp?eventId=<%=event.getEventId()%>">Delete</a>
            </td>
        </tr>
        <%
            i++;
        }
        %>
    </table>
</div>
</body>
</html>