package com.mvc.controller;

import java.io.File;
import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.mvc.beans.EventBean;
import com.mvc.dao.EventDAO;

@WebServlet("/EventAddAction")
@MultipartConfig
public class EventAddAction extends HttpServlet {

	/*
	* @author Tobin
	* @Date 16.09.2025
	* @version 1.0
	* @purpose : controller/class for Event Add
	*/
	
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

		 // Read form inputs
        String eventName = request.getParameter("eventName");
        String eventCategory = request.getParameter("eventCategory");
        String eventStatus = request.getParameter("eventStatus");
        String eventTotalSlots = request.getParameter("eventTotalSlots");

        // Handle file upload
        Part filePart = request.getPart("eventImage");
        String fileName = null;

        if (filePart != null && filePart.getSize() > 0) {
            fileName = filePart.getSubmittedFileName();

            String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            filePart.write(uploadPath + File.separator + fileName);
        }

        // Populate EventBean
        EventBean eventBean = new EventBean();
        eventBean.setEventName(eventName);
        eventBean.setEventCategory(eventCategory);
        eventBean.setEventStatus(eventStatus);
        eventBean.setEventTotalSlots(Integer.parseInt(eventTotalSlots));

        if (fileName != null) {
            eventBean.setEventImage("images/" + fileName);
        }

        // Save to DB
        boolean flag = false;
		try {
			flag = EventDAO.insertEvent(eventBean);
		} catch (SQLException e) {
			
			e.printStackTrace();
		}

        if (flag) {
            response.sendRedirect("events.jsp");
        } else {
            response.sendRedirect("error.html");
        }
    }
}
