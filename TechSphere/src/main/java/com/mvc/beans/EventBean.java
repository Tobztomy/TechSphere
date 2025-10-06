package com.mvc.beans;

public class EventBean {
	
	/*
	*
	* @author Tobin
	* @Date 15.09.2025
	* @version 1.0
	* @purpose : Bean/Model/POJO class for Event
	*/
	
	private int eventId;
    private String eventName;
    private String eventCategory;
    private String eventStatus;
    private int eventTotalSlots;
    private String eventImage;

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

    /*
     * @return the Event Name
     */
    
    public String getEventName() {
        return eventName;
    }

    /*
     * @param Event Name the Event Name to set
     */
    
    public void setEventName(String eventName) {
        this.eventName = eventName;
    }

    /*
     * @return the Event Category
     */
    
    public String getEventCategory() {
        return eventCategory;
    }

    /*
     * @param Event Category the Event Category to set
     */
    
    public void setEventCategory(String eventCategory) {
        this.eventCategory = eventCategory;
    }

    /*
     * @return the Event Status
     */
    
    public String getEventStatus() {
        return eventStatus;
    }

    /*
     * @param Event Status the Event Status to set
     */
    
    public void setEventStatus(String eventStatus) {
        this.eventStatus = eventStatus;
    }

    /*
     * @return the Event Total Slots
     */
    
    public int getEventTotalSlots() {
        return eventTotalSlots;
    }

    /*
     * @param Event Total Slots the Event Total Slots to set
     */
    
    public void setEventTotalSlots(int eventTotalSlots) {
        this.eventTotalSlots = eventTotalSlots;
    }
    
    /*
     * @return the Event Image
     */
    
    public String getEventImage() {
        return eventImage;
    }
    
    /*
     * @param Event Image the Event Image to set
     */
    
    public void setEventImage(String eventImage) {
        this.eventImage = eventImage;
    }
}
