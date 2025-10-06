package com.mvc.beans;

public class CoordinatorBean {
	
	/*
	*
	* @author Tobin
	* @Date 20.09.2025
	* @version 1.0
	* @purpose : Bean/Model/POJO class for Coordinator
	*/
	
	 	private int coordinatorId;
	    private String coordinatorName;
	    private String coordinatorEmail;
	    private String coordinatorContactNumber;
	    private int eventId; 
	    
	    /*
	     * @return the Coordinator Id
	     */
	    
	    public int getCoordinatorId() {
	        return coordinatorId;
	    }
	    
	    /*
	     * @param Coordinator Id the Coordinator Id to set
	     */
	    
	    public void setCoordinatorId(int coordinatorId) {
	        this.coordinatorId = coordinatorId;
	    }

	    /*
	     * @return the Coordinator Name
	     */
	    
	    public String getCoordinatorName() {
	        return coordinatorName;
	    }
	    
	    /*
	     * @param Coordinator Name the Coordinator Name to set
	     */
	    
	    public void setCoordinatorName(String coordinatorName) {
	        this.coordinatorName = coordinatorName;
	    }

	    /*
	     * @return the Coordinator Email
	     */
	    
	    public String getCoordinatorEmail() {
	        return coordinatorEmail;
	    }
	    
	    /*
	     * @param Coordinator Email the Coordinator Email to set
	     */
	    
	    public void setCoordinatorEmail(String coordinatorEmail) {
	        this.coordinatorEmail = coordinatorEmail;
	    }

	    /*
	     * @return the Coordinator Contact Number
	     */
	    
	    public String getCoordinatorContactNumber() {
	        return coordinatorContactNumber;
	    }
	    
	    /*
	     * @param Coordinator Contact Number the Coordinator Contact Number to set
	     */
	    
	    public void setCoordinatorContactNumber(String coordinatorContactNumber) {
	        this.coordinatorContactNumber = coordinatorContactNumber;
	    }
	    
	    /*
	     * @return the Event Id
	     */
	    
	    public int getEventId() {
	        return eventId;
	    }
	    
	    /*
	     * @param Event Id the Event Id to set
	     */
	    
	    public void setEventId(int eventId) {
	        this.eventId = eventId;
	    }
}
