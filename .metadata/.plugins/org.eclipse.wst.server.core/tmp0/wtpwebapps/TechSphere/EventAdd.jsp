<%@ include file="header.jsp" %>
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

    .form-container input[type="text"],
    .form-container input[type="number"],
    .form-container input[type="file"],
    .form-container select {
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
<h2>Add Event</h2>
    <form name="eventForm" method="post" action="EventAddAction" enctype="multipart/form-data">
        
        Event Name: <input type="text" name="eventName" required /><br><br>
        
        Event Category: <input type="text" name="eventCategory" required /><br><br>
        
        Event Status: 
        <select name="eventStatus" required>
            <option value="">--Select Status--</option>
            <option value="Active">Active</option>
            <option value="Inactive">Inactive</option>
            <option value="Completed">Completed</option>
            <option value="Cancelled">Cancelled</option>
        </select><br><br>
            
        Total Slots: <input type="number" name="eventTotalSlots" required /><br><br>
        
        Event Image: <input type="file" name="eventImage" accept="image/*" required><br/>
        
        <input type="submit" value="Save Event" class="btn-submit" />
    </form>
</div>

<%@ include file="footer.html" %>