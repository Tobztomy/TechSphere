<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.mvc.beans.CoordinatorBean" %>
<%@ page import="com.mvc.dao.CoordinatorDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    int coordinatorId = Integer.parseInt(request.getParameter("coordinatorId"));
    String coordinatorName = request.getParameter("coordinatorName");
    String coordinatorEmail = request.getParameter("coordinatorEmail");
    String coordinatorContactNumber = request.getParameter("coordinatorContactNumber");
    int eventId = Integer.parseInt(request.getParameter("eventId"));

    // Populate CoordinatorBean
    CoordinatorBean coordinatorBean = new CoordinatorBean();
    coordinatorBean.setCoordinatorId(coordinatorId);
    coordinatorBean.setCoordinatorName(coordinatorName);
    coordinatorBean.setCoordinatorEmail(coordinatorEmail);
    coordinatorBean.setCoordinatorContactNumber(coordinatorContactNumber);
    coordinatorBean.setEventId(eventId);

    // Update DB
    boolean flag = CoordinatorDAO.updateCoordinator(coordinatorBean);

    if (flag) {
        response.sendRedirect("Coordinator.jsp");   // success
    } else {
        response.sendRedirect("error.html");         // failure
    }
%>
</body>
</html>