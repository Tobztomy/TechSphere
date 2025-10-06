package com.mvc.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import com.mvc.beans.EventBean;
import com.mvc.beans.ParticipantBean;
import com.mvc.dao.EventDAO;
import com.mvc.dao.ParticipantDAO;




@WebServlet("/EventReportServlet")
public class EventReportServlet extends HttpServlet{

	/*
	* @author Tobin
	* @Date 21.09.2025
	* @version 1.0
	* @purpose : controller/class for Event Report
	*/
	
	private static final long serialVersionUID = 1L;


	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int eventId = Integer.parseInt(request.getParameter("eventId"));
        List<ParticipantBean> participants = null;
        String eventName = "";

        try {
            // Fetch participants
            participants = ParticipantDAO.getParticipantsByEvent(eventId);

            // Fetch event details for event name
            EventBean eventBean = new EventBean();
            eventBean.setEventId(eventId);
            eventBean = EventDAO.fetchEventById(eventBean);

            if (eventBean != null) {
                eventName = eventBean.getEventName();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=Event_" + eventName + "_Report.pdf");

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();
            Font boldFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18); // bold + bigger size
            Font normalFont = FontFactory.getFont(FontFactory.HELVETICA, 14);    // normal text

            Paragraph title1 = new Paragraph("TechSphere", boldFont);
            title1.setAlignment(Element.ALIGN_CENTER);

            Paragraph title2 = new Paragraph("Event Report", normalFont);
            title2.setAlignment(Element.ALIGN_CENTER);

            document.add(title1);
            document.add(title2);
            document.add(new Paragraph("Event Name: " + eventName));
            document.add(new Paragraph("Total Participants: " + (participants != null ? participants.size() : 0)));
            document.add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(6);
            table.addCell("ID");
            table.addCell("Name");
            table.addCell("College");
            table.addCell("Department");
            table.addCell("Phone");
            table.addCell("Email");

            if (participants != null) {
                for (ParticipantBean p : participants) {
                    table.addCell(String.valueOf(p.getParticipantId()));
                    table.addCell(p.getParticipantName());
                    table.addCell(p.getParticipantCollege());
                    table.addCell(p.getParticipantDepartment());
                    table.addCell(p.getParticipantPhone());
                    table.addCell(p.getParticipantEmail());
                }
            }

            document.add(table);
            document.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
