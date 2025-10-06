<%@ page import="com.mvc.beans.EventBean" %>
<%@ page import="com.mvc.beans.SlotBean" %>
<%@ page import="com.mvc.dao.EventDAO" %>
<%@ page import="com.mvc.dao.SlotDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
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
    int slotId = Integer.parseInt(request.getParameter("slotId"));
    SlotBean slot = SlotDAO.fetchSlotById(slotId); // Fetch slot details
    List<EventBean> eventList = EventDAO.getAllEvents(); // Fetch event list
%>

<h2>Edit Event Slot</h2>

    <form name="slotEditForm" method="post" action="SlotEditAction.jsp">
        
        <!-- Hidden field for slotId -->
        <input type="hidden" name="slotId" value="<%= slot.getSlotId() %>" />

        <label for="eventId">Event Name:</label>
        <select id="eventId" name="eventId" required>
            <option value="">--Select Event--</option>
            <%
                for(EventBean e : eventList) {
                    String selected = (e.getEventId() == slot.getEventId()) ? "selected" : "";
            %>
                <option value="<%= e.getEventId() %>" <%= selected %>>
                    <%= e.getEventName() %>
                </option>
            <%
                }
            %>
        </select>
        
        <label for="slotTime">Slot Time:</label>
        <input type="text" id="slotTime" name="slotTime" value="<%= slot.getSlotTime() %>" required /><br>
        
        <input type="submit" value="Update Slot" class="btn-submit" />
    </form>
</div>
<%@ include file="footer.html" %>