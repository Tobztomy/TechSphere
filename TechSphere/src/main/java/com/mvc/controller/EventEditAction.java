package com.mvc.controller;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.mvc.beans.EventBean;
import com.mvc.dao.EventDAO;

@WebServlet("/EventEditAction")
@MultipartConfig
public class EventEditAction extends HttpServlet{

	/*
	* @author Tobin
	* @Date 16.09.2025
	* @version 1.0
	* @purpose : controller/class for Event Edit
	*/
	
	private static final long serialVersionUID = 1L;
	

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            String eventName = request.getParameter("eventName");
            String eventCategory = request.getParameter("eventCategory");
            String eventStatus = request.getParameter("eventStatus");
            String totalSlotsStr = request.getParameter("eventTotalSlots");

            int eventTotalSlots = 0;
            if (totalSlotsStr != null && !totalSlotsStr.trim().isEmpty()) {
                eventTotalSlots = Integer.parseInt(totalSlotsStr);
            }

            // Fetch old event details from DB
            EventBean oldEvent = new EventBean();
            oldEvent.setEventId(eventId);
            oldEvent = EventDAO.fetchEventById(oldEvent);

            // Handle file upload
            Part filePart = request.getPart("eventImage");
            String fileName = null;
            String filePath = null;

            if (filePart != null && filePart.getSize() > 0) {
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdir();

                fileName = new File(filePart.getSubmittedFileName()).getName();
                filePath = uploadPath + File.separator + fileName;
                filePart.write(filePath);
            }

            // Prepare updated bean
            EventBean eventBean = new EventBean();
            eventBean.setEventId(eventId);

            // Preserve old values if form values are empty
            eventBean.setEventName((eventName != null && !eventName.trim().isEmpty()) ? eventName : oldEvent.getEventName());
            eventBean.setEventCategory((eventCategory != null && !eventCategory.trim().isEmpty()) ? eventCategory : oldEvent.getEventCategory());
            eventBean.setEventStatus((eventStatus != null && !eventStatus.trim().isEmpty()) ? eventStatus : oldEvent.getEventStatus());
            eventBean.setEventTotalSlots((eventTotalSlots > 0) ? eventTotalSlots : oldEvent.getEventTotalSlots());

            // Preserve old image if no new one uploaded
            if (filePath != null) {
                eventBean.setEventImage("uploads/" + fileName); // relative path for JSP
            } else {
                eventBean.setEventImage(oldEvent.getEventImage());
            }

            
            // Update in DB
            boolean flag = EventDAO.updateEvent(eventBean);

            if (flag) {
                response.sendRedirect("events.jsp"); // success
            } else {
                response.sendRedirect("error.html"); // failure
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.html");
        }
    }

}
