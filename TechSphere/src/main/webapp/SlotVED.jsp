<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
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
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<div>
		<h1>Event Slots</h1>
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
				<td><a href="SlotEdit.jsp?slotId=<%=slot.getSlotId()%>">Edit</a>
					<a href="SlotDelete.jsp?slotId=<%=slot.getSlotId()%>">Delete</a></td>
			</tr>
			<%
			i++;
			}
			%>
		</table>
	</div>
</body>
</html>