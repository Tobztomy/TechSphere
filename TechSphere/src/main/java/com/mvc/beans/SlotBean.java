package com.mvc.beans;


public class SlotBean {
	
	/*
	*
	* @author Tobin
	* @Date 16.09.2025
	* @version 1.0
	* @purpose : Bean/Model/POJO class for Slot
	*/
	
	private int slotId;
	private int eventId;
	private String slotTime;
	
	/*
     * @return the slot id
     */
	public int getSlotId() {
		return slotId;
	}
	/*
     * @param slot id the slot id to set
     */
	public void setSlotId(int slotId) {
		this.slotId = slotId;
	}

	/*
     * @return the event id
     */
	public int getEventId() {
		return eventId;
	}
	
	/*
     * @param event id the event id to set
     */

	public void setEventId(int eventId) {
		this.eventId = eventId;
	}

	/*
     * @return the slot time
     */
	public String getSlotTime() {
		return slotTime;
	}

	/*
     * @param slot time the slot time to set
     */
	
	public void setSlotTime(String slotTime) {
		this.slotTime = slotTime;
	}
}
