package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mvc.beans.EventBean;

public class EventDAO {
	static Connection con = null;
	static PreparedStatement pst = null;
	static ResultSet rs = null;
	static boolean flag = false;
	
	// --------------START------get connection---------------
	/*
	*
	* @author Tobin
	* @Date 15.09.2025
	* @version 1.0
	* @purpose : DAO/class for Event
	*/
	public static Connection getDbConnection() throws SQLException {

		try {
			DBDAO.connect();
			con = DBDAO.getDbCon();
		} catch (ClassNotFoundException ex) {
			ex.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return con;
	}
	
	// ------------------END-------------database connection---------

		// --------------START------insert details-------------------------

	
	public static boolean insertEvent(EventBean eventBean) throws SQLException {
	    boolean flag = false;
	    Connection con = null;
	    PreparedStatement pst = null;

	    try {
	        con = getDbConnection();
	        String sql = "INSERT INTO event(event_name, event_category, event_total_slots, event_status,event_image) VALUES(?,?,?,?,?)";
	        pst = con.prepareStatement(sql);

	        pst.setString(1, eventBean.getEventName());
	        pst.setString(2, eventBean.getEventCategory()); 
	        pst.setInt(3, eventBean.getEventTotalSlots());
	        pst.setString(4, eventBean.getEventStatus());
	        pst.setString(5, eventBean.getEventImage());

	        pst.executeUpdate();
	        flag = true;
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        DBDAO.dbClose();
	    }

	    return flag;
	}
	
	// --------------END------insert details-------------------------

		// ---------------------------------list----------------------------------------

	
	public static List<EventBean> getAllEvents() throws SQLException {
	    List<EventBean> eventBeanList = new ArrayList<EventBean>();
	    Connection con = null;
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try {
	        con = getDbConnection();
	        pst = con.prepareStatement("SELECT * FROM event");
	        rs = pst.executeQuery();

	        while (rs.next()) {
	            EventBean event = new EventBean();
	            event.setEventId(rs.getInt("event_id"));
	            event.setEventName(rs.getString("event_name"));
	            event.setEventCategory(rs.getString("event_category"));
	            event.setEventTotalSlots(rs.getInt("event_total_slots"));
	            event.setEventStatus(rs.getString("event_status"));
	            event.setEventImage(rs.getString("event_image")); 

	            eventBeanList.add(event);
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        DBDAO.dbClose();
	    }

	    return eventBeanList;
	}

	// --------------END----------------------------------------------------------------

		// ---------------------------------fetchEventById--------------------------------------
		
	
	public static EventBean fetchEventById(EventBean eventBean) throws SQLException {
	    Connection con = null;
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try {
	        con = getDbConnection(); // reuse your DB connection method
	        pst = con.prepareStatement("SELECT * FROM event WHERE event_id = ?");
	        pst.setInt(1, eventBean.getEventId());

	        rs = pst.executeQuery();

	        if (rs.next()) {
	            eventBean.setEventId(rs.getInt("event_id"));
	            eventBean.setEventName(rs.getString("event_name"));
	            eventBean.setEventCategory(rs.getString("event_category"));
	            eventBean.setEventStatus(rs.getString("event_status"));
	            eventBean.setEventTotalSlots(rs.getInt("event_total_slots"));
	            eventBean.setEventImage(rs.getString("event_image"));
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    } 
	    return eventBean;
	}
	
	// --------------END----------------------------------------------------------------

		// ---------------------------------updateEvent--------------------------------------
		
	
	public static boolean updateEvent(EventBean eventBean) throws Exception {
	    Connection con = null;
	    PreparedStatement pst = null;
	    boolean flag = false;

	    try {
	        con = getDbConnection();
	        pst = con.prepareStatement("UPDATE event SET event_name = ?, event_category = ?, event_status = ?, event_total_slots = ?, event_image = ? WHERE event_id = ?");

	        pst.setString(1, eventBean.getEventName());
	        pst.setString(2, eventBean.getEventCategory());
	        pst.setString(3, eventBean.getEventStatus());
	        pst.setInt(4, eventBean.getEventTotalSlots());
	        pst.setString(5, eventBean.getEventImage());
	        pst.setInt(6, eventBean.getEventId());
	        pst.executeUpdate();
	        flag = true;

	    } catch (SQLException sql) {
	        sql.printStackTrace();
	    } 

	    return flag;
	}
	
		// --------------END----------------------------------------------------------------

		// ---------------------------------deleteEventById--------------------------------------
		
	
	public static boolean deleteEventById(EventBean eventBean) throws Exception {
	    Connection con = null;
	    PreparedStatement pst = null;
	    boolean flag = false;

	    try {
	        con = getDbConnection();
	        pst = con.prepareStatement("DELETE FROM event WHERE event_id = ?");
	        pst.setInt(1, eventBean.getEventId());
	        pst.executeUpdate();
	        flag = true;
	    } catch (SQLException sql) {
	        sql.printStackTrace();
	    }

	    return flag;
	}
	
	// --------------END----------------------------------------------------------------

	// ---------------------------------getParticipantCount--------------------------------------

	
	public static int getParticipantCount(int eventId) {
        int count = 0;
        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT COUNT(*) FROM participant WHERE event_id=?");
            pst.setInt(1, eventId);
            rs = pst.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return count;
    }
	
	// ---------------------------------------end-------------------------------

}
