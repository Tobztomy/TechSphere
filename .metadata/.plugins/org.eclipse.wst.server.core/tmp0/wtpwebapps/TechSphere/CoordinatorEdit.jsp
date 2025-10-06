<%@ page import="com.mvc.beans.CoordinatorBean" %>
<%@ page import="com.mvc.beans.EventBean" %>
<%@ page import="com.mvc.dao.CoordinatorDAO" %>
<%@ page import="com.mvc.dao.EventDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>

<%
    int coordinatorId = Integer.parseInt(request.getParameter("coordinatorId"));
    CoordinatorBean coordinatorBean = new CoordinatorBean();
    coordinatorBean.setCoordinatorId(coordinatorId);

    // Fetch coordinator details
    CoordinatorBean coordinator = CoordinatorDAO.fetchCoordinatorById(coordinatorBean);

    // Fetch all events (for dropdown)
    List<EventBean> eventList = EventDAO.getAllEvents();
%>
<%@ include file="header.jsp"%>

<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f5f5f5;
	color:black;
}

/* Container for form */
.form-container {
	width: 30%;
	margin: 100px auto 50px auto; /* pushes below header */
	background: #fff;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
}

.form-container h2 {
	text-align: center;
	margin-bottom: 20px;
	color: #333;
}

.form-container label {
	display: block;
	font-weight: bold;
	margin-bottom: 2px;
	color: #555;
}

.form-container input[type="text"], .form-container input[type="number"],
	.form-container input[type="file"],.form-container input[type="email"], .form-container select {
	width: 100%;
	padding: 8px;
	margin-bottom: 15px;
	border: 1px solid #ccc;
	border-radius: 5px;
}

.btn-submit {
	display: block;
	width: 100%;
	background: #007BFF;
	color: white;
	font-size: 16px;
	font-weight: bold;
	padding: 10px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}

.btn-submit:hover {
	background: #0056b3;
}
</style>
<div class="form-container">
<h2>Edit Coordinator</h2>
    <form name="CoordinatorEdit" method="post" action="CoordinatorEditAction.jsp">
        <!-- Hidden ID -->
        <input type="hidden" name="coordinatorId" value="<%=coordinator.getCoordinatorId()%>" /><br>

        Coordinator Name: 
        <input type="text" name="coordinatorName" value="<%=coordinator.getCoordinatorName()%>" required /><br><br>

        Email: 
        <input type="email" name="coordinatorEmail" value="<%=coordinator.getCoordinatorEmail()%>" required /><br><br>

        Contact Number: 
        <input type="text" name="coordinatorContactNumber" value="<%=coordinator.getCoordinatorContactNumber()%>" required /><br><br>

        Event: 
        <select name="eventId" required>
            <option value="">--Select Event--</option>
            <%
                for(EventBean e : eventList) {
                    String selected = (e.getEventId() == coordinator.getEventId()) ? "selected" : "";
            %>
                <option value="<%= e.getEventId() %>" <%=selected%>><%= e.getEventName() %></option>
            <% } %>
        </select><br><br>

        <input type="submit" value="Update" class="btn-submit"/>
    </form>
    </div>
<%@ include file="footer.html" %>