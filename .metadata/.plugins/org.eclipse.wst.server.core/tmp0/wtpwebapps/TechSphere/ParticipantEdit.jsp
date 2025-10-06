<%@ include file="header.jsp"%>
<%@ page import="com.mvc.beans.ParticipantBean" %>
<%@ page import="com.mvc.dao.ParticipantDAO"%>

<%
    String participantIdStr = request.getParameter("participantId");
    int participantId = Integer.parseInt(participantIdStr);

    ParticipantBean participant = ParticipantDAO.fetchParticipantById(participantId);
%>

<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f5f5f5;
	color:black;
}
.form-container {
	width: 35%;
	margin: 100px auto 50px auto;
	background: #fff;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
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
.form-container input[type="email"], .form-container select {
	width: 100%;
	padding: 8px;
	margin-bottom: 15px;
	border: 1px solid #ccc;
	border-radius: 5px;
}
.btn-submit {
	display: block;
	width: 100%;
	background: #28a745;
	color: white;
	font-size: 16px;
	font-weight: bold;
	padding: 10px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}
.btn-submit:hover {
	background: #218838;
}
</style>

<div class="form-container">
<h2>Edit Participant</h2>
    <form action="ParticipantEditAction.jsp" method="post">
        <input type="hidden" name="participantId" value="<%= participant.getParticipantId() %>" />
        <input type="hidden" name="eventId" value="<%= participant.getEventId() %>" />

        <label>Name:</label>
        <input type="text" name="participantName" value="<%= participant.getParticipantName() %>" required />

        <label>College:</label>
        <input type="text" name="participantCollege" value="<%= participant.getParticipantCollege() %>" required />

        <label>Department:</label>
        <input type="text" name="participantDepartment" value="<%= participant.getParticipantDepartment() %>" required />

        <label>Phone Number:</label>
        <input type="text" name="participantPhone" value="<%= participant.getParticipantPhone() %>" 
               pattern="[0-9]{10}" title="Enter 10 digit phone number" required />

        <label>Email:</label>
        <input type="email" name="participantEmail" value="<%= participant.getParticipantEmail() %>" required />

        <input type="submit" value="Update" class="btn-submit"/>
    </form>
</div>

<%@ include file="footer.html" %>
