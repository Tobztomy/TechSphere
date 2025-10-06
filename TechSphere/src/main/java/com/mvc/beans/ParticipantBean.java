package com.mvc.beans;

public class ParticipantBean {
	
	/*
	*
	* @author Tobin
	* @Date 18.09.2025
	* @version 1.0
	* @purpose : Bean/Model/POJO class for Participant
	*/
	
	private int participantId;
	private String participantName;
	private String participantCollege;
	private String participantDepartment;
	private String participantPhone;
	private String participantEmail;
	private int eventId;

	/*
     * @return the Participant id
     */
	public int getParticipantId() {
		return participantId;
	}

	/*
     * @param Participant id the Participant id to set
     */
	
	public void setParticipantId(int participantId) {
		this.participantId = participantId;
	}

	/*
     * @return the Participant name
     */
	
	public String getParticipantName() {
		return participantName;
	}

	/*
     * @param Participant name the Participant name to set
     */
	
	public void setParticipantName(String participantName) {
		this.participantName = participantName;
	}

	/*
     * @return the Participant College
     */
	
	public String getParticipantCollege() {
		return participantCollege;
	}

	/*
     * @param Participant College the Participant College to set
     */
	
	public void setParticipantCollege(String participantCollege) {
		this.participantCollege = participantCollege;
	}

	/*
     * @return the Participant Department
     */
	
	public String getParticipantDepartment() {
		return participantDepartment;
	}

	/*
     * @param Participant Department the Participant Department to set
     */
	
	public void setParticipantDepartment(String participantDepartment) {
		this.participantDepartment = participantDepartment;
	}

	/*
     * @return the Participant Phone
     */
	
	public String getParticipantPhone() {
		return participantPhone;
	}

	/*
     * @param Participant Phone the Participant Phone to set
     */
	
	public void setParticipantPhone(String participantPhone) {
		this.participantPhone = participantPhone;
	}

	/*
     * @return the Participant Email
     */
	
	public String getParticipantEmail() {
		return participantEmail;
	}

	/*
     * @param Participant Email the Participant Email to set
     */
	
	public void setParticipantEmail(String participantEmail) {
		this.participantEmail = participantEmail;
	}

	/*
     * @return the Participant Event Id
     */
	
	public int getEventId() {
		return eventId;
	}

	/*
     * @param Participant Event Id the Participant Event Id to set
     */
	
	public void setEventId(int eventId) {
		this.eventId = eventId;
	}
}
