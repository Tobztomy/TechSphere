
<%@ page import="com.mvc.beans.EventBean"%>
<%@ page import="com.mvc.dao.EventDAO"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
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
	.form-container input[type="file"], .form-container select {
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
	<%
	int eventId = Integer.parseInt(request.getParameter("eventId"));
	EventBean eventBean = new EventBean();
	eventBean.setEventId(eventId);

	// Fetch event details from DB
	EventBean event = EventDAO.fetchEventById(eventBean);
	%>

	<h2>Edit Event</h2>
	<form name="EventEdit" method="post" action="EventEditAction"
		enctype="multipart/form-data">
		<!-- Hidden ID -->
		<input type="hidden" name="eventId" value="<%=event.getEventId()%>" /><br>

		Event Name: <input type="text" name="eventName"
			value="<%=event.getEventName()%>" /><br> Category: <input
			type="text" name="eventCategory"
			value="<%=event.getEventCategory()%>" /><br> Event Status: <select
			name="eventStatus" required>
			<option value="">--Select Status--</option>
			<option value="Active"
				<%="Active".equalsIgnoreCase(event.getEventStatus()) ? "selected" : ""%>>Active</option>
			<option value="Inactive"
				<%="Inactive".equalsIgnoreCase(event.getEventStatus()) ? "selected" : ""%>>Inactive</option>
			<option value="Completed"
				<%="Completed".equalsIgnoreCase(event.getEventStatus()) ? "selected" : ""%>>Completed</option>
			<option value="Cancelled"
				<%="Cancelled".equalsIgnoreCase(event.getEventStatus()) ? "selected" : ""%>>Cancelled</option>
		</select> <br>

		<!-- Show current image -->
		<p>Current Image:</p>
		<%
		if (event.getEventImage() != null && !event.getEventImage().trim().isEmpty()) {
		%>
		<img src="<%=event.getEventImage()%>" alt="Event Image" width="120"
			height="100"><br>
		<%
		} else {
		%>
		<span>No image uploaded</span><br>
		<%
		}
		%>

		<!-- Upload new image -->
		<p>Upload New Image (optional):</p>
		<input type="file" name="eventImage" accept="image/*"><br />

		Total Slots: <input type="number" name="eventTotalSlots"
			value="<%=event.getEventTotalSlots()%>" /><br>
		<br> <input type="submit" value="Update" class="btn-submit" />
	</form>
</div>
<%@ include file="footer.html" %>