<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.mvc.beans.CoordinatorBean" %>
<%@ page import="com.mvc.dao.CoordinatorDAO" %>
<%
    // Get form parameters
    String coordinatorName = request.getParameter("coordinatorName");
    String coordinatorEmail = request.getParameter("coordinatorEmail");
    String coordinatorContactNumber = request.getParameter("coordinatorContactNumber");
    int eventId = Integer.parseInt(request.getParameter("eventId"));

    // Create and populate bean
    CoordinatorBean coordinatorBean = new CoordinatorBean();
    coordinatorBean.setCoordinatorName(coordinatorName);
    coordinatorBean.setCoordinatorEmail(coordinatorEmail);
    coordinatorBean.setCoordinatorContactNumber(coordinatorContactNumber);
    coordinatorBean.setEventId(eventId);

    // Call DAO
    boolean flag = CoordinatorDAO.insertCoordinator(coordinatorBean);

    if (flag) {
        response.sendRedirect("Coordinator.jsp");   
    } else {
        response.sendRedirect("error.html");        
    }
%>