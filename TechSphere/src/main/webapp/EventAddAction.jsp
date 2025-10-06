<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.io.*" %>
<%@ page import="javax.servlet.http.Part" %>
<%@ page import="javax.servlet.annotation.MultipartConfig" %>
    
    <%@ page import="com.mvc.beans.EventBean" %>
    <%@ page import="com.mvc.dao.EventDAO" %>
<%
    // Get form parameters
    String eventName = request.getParameter("eventName");
    String eventCategory = request.getParameter("eventCategory");
    String eventStatus = request.getParameter("eventStatus");
    String eventTotalSlots = request.getParameter("eventTotalSlots");

    
    Part filePart = request.getPart("eventImage"); // Name of file input
    String fileName = filePart.getSubmittedFileName();

    // Save image to 'images' folder in webapp
    String uploadPath = application.getRealPath("") + File.separator + "images";
    File uploadDir = new File(uploadPath);
    if(!uploadDir.exists()) uploadDir.mkdir();  // Create folder if not exists

    String filePath = uploadPath + File.separator + fileName;
    filePart.write(filePath); 
    
    // Create EventBean and set values
    EventBean eventBean = new EventBean();
    eventBean.setEventName(eventName);
    eventBean.setEventCategory(eventCategory);
    eventBean.setEventStatus(eventStatus);
    eventBean.setEventTotalSlots(Integer.parseInt(eventTotalSlots));
    eventBean.setEventImage("images/" + fileName);
    // Insert using DAO
    boolean flag = EventDAO.insertEvent(eventBean);

    if (flag) {
        response.sendRedirect("events.jsp");   // Success page
    } else {
        response.sendRedirect("error.html");  // Error page
    }
    
    %>