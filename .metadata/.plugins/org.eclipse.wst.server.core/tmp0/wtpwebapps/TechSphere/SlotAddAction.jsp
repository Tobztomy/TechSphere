<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beans.SlotBean" %>
    <%@ page import="com.mvc.dao.SlotDAO" %>
    <%
        // Get form parameters
        int eventId = Integer.parseInt(request.getParameter("eventId"));
        String slotTime = request.getParameter("slotTime");

        // Create SlotBean and set values
        SlotBean slotBean = new SlotBean();
        slotBean.setEventId(eventId);
        slotBean.setSlotTime(slotTime);

        // Insert slot using DAO
        boolean flag = SlotDAO.insertSlot(slotBean);

        if(flag){
            response.sendRedirect("SlotList.jsp"); // Redirect to slot list or success page
        } else {
            response.sendRedirect("error.html"); // Redirect to error page
        }
   
%>