<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beans.CoordinatorBean"%>
<%@ page import="com.mvc.dao.CoordinatorDAO"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%
	int coordinatorId = Integer.parseInt(request.getParameter("coordinatorId"));

	CoordinatorBean coordinatorBean = new CoordinatorBean();
	coordinatorBean.setCoordinatorId(coordinatorId);

	boolean flag = CoordinatorDAO.deleteCoordinatorById(coordinatorBean);

	if (flag) {
		response.sendRedirect("Coordinator.jsp"); // back to list
	} else {
		response.sendRedirect("error.html"); // failure
	}
	%>
</body>
</html>