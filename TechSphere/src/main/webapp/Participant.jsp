<%@ include file="header.jsp"%>
<%@ page import="com.mvc.beans.ParticipantBean" %>
<%@ page import="com.mvc.beans.EventBean"%>
<%@ page import="com.mvc.dao.EventDAO"%>
<%@ page import="com.mvc.dao.ParticipantDAO"%>
<%@ page import="java.util.List"%>

<%
    String eventIdStr = request.getParameter("eventId");
    int eventId = Integer.parseInt(eventIdStr);

    // Prepare EventBean and fetch details
    EventBean event = new EventBean();
    event.setEventId(eventId);
    event = EventDAO.fetchEventById(event);
%>
<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f5f5f5;
	color:black;
}

/* Container for form */
.form-container {
	width: 35%;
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
<h2>Register Participant for : <%= event.getEventName() %></h2>
    <form action="ParticipantAddAction.jsp" method="post">
        <!-- Hidden Event ID -->
        <input type="hidden" name="eventId" value="<%= eventId %>" /><br>

        <label>Name:</label>
        <input type="text" name="participantName" required /><br>

        <label>College:</label>
        <input type="text" name="participantCollege" required /><br>

        <label>Department:</label>
        <input type="text" name="participantDepartment" required /><br>

        <label>Phone Number:</label>
        <input type="text" name="participantPhone" pattern="[0-9]{10}" title="Enter 10 digit phone number" required />
		<br>
		<label>Email:</label>
        <input type="email" name="participantEmail" required />
		<br>
        <input type="submit" value="Register" class="btn-submit"/>
    </form>
</div>


<%@ include file="footer.html" %>