<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beans.EventBean" %>
    <%@ page import="com.mvc.dao.EventDAO" %>
<%
    int eventId = Integer.parseInt(request.getParameter("eventId"));
    String eventName = request.getParameter("eventName");
    String eventCategory = request.getParameter("eventCategory");
    String eventStatus = request.getParameter("eventStatus");
    String coordinator = request.getParameter("coordinator");
    int eventTotalSlots = Integer.parseInt(request.getParameter("eventTotalSlots"));

    // Create and populate bean
    EventBean eventBean = new EventBean();
    eventBean.setEventId(eventId);
    eventBean.setEventName(eventName);
    eventBean.setEventCategory(eventCategory);
    eventBean.setEventStatus(eventStatus);
    eventBean.setEventTotalSlots(eventTotalSlots);

    // Call DAO
    boolean flag = EventDAO.updateEvent(eventBean);

    if (flag) {
        response.sendRedirect("events.jsp");   // success
    } else {
        response.sendRedirect("error.html");  // failure
    }
%>