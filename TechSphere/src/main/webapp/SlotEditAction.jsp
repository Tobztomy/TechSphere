<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beans.SlotBean"%>
<%@ page import="com.mvc.dao.SlotDAO"%>
<%
int slotId = Integer.parseInt(request.getParameter("slotId"));
int eventId = Integer.parseInt(request.getParameter("eventId"));
String slotTime = request.getParameter("slotTime");

// Create and populate SlotBean
SlotBean slotBean = new SlotBean();
slotBean.setSlotId(slotId);
slotBean.setEventId(eventId);
slotBean.setSlotTime(slotTime);

// Call DAO to update
boolean flag = SlotDAO.updateSlot(slotBean);

if (flag) {
	response.sendRedirect("SlotList.jsp"); 
} else {
	response.sendRedirect("error.html"); 
}
%>
