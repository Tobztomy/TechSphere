<%@ include file="header.jsp" %>
    <%@ page import="com.mvc.beans.SlotBean" %>
<%@ page import="com.mvc.beans.EventBean"%>
<%@ page import="com.mvc.dao.EventDAO"%>
<%@ page import="com.mvc.beans.SlotBean"%>
<%@ page import="com.mvc.dao.SlotDAO"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%
List<SlotBean> slotList = SlotDAO.getAllSlots();
int i = 1;
%>
<style>
    body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f5f5f5;
	color:black;
}
    .event-container {
    width: 90%;
    margin: 100px auto 40px auto; 
    background: #fff;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
}
    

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
		<h1>Events</h1><br><br>
    <a href="SlotAdd.jsp">+ New Slot</a><br><br>
		<table border="1">
			<tr>
				<th>SL. No</th>
				<th>Event Name</th>
				<th>Slot Time</th>
				<th>Action</th>
			</tr>

			<%
			for (SlotBean slot : slotList) {
				EventBean eventBeanParam = new EventBean();
				eventBeanParam.setEventId(slot.getEventId());
				EventBean event = null;

				event = EventDAO.fetchEventById(eventBeanParam);
			%>
			<tr>
				<td><%=i%></td>
				<td><%=(event != null) ? event.getEventName() : "Unknown Event"%></td>
				<td><%=slot.getSlotTime()%></td>
				<td class="action-links"><a href="SlotEdit.jsp?slotId=<%=slot.getSlotId()%>">Edit</a> |
					<a href="SlotDelete.jsp?slotId=<%=slot.getSlotId()%>">Delete</a></td>
			</tr>
			<%
			i++;
			}
			%>
		</table>
	</div>
<%@ include file="footer.html" %>