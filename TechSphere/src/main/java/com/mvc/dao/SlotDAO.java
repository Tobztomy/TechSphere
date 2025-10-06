package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mvc.beans.SlotBean;

public class SlotDAO {
	static Connection con = null;
	static PreparedStatement pst = null;
	static ResultSet rs = null;
	static boolean flag = false;
	
	// --------------START------get connection---------------
	/*
	*
	* @author Tobin
	* @Date 16.09.2025
	* @version 1.0
	* @purpose : DAO/class for Slot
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

	
	public static boolean insertSlot(SlotBean slotBean) throws SQLException {
        boolean flag = false;
        Connection con = null;
        PreparedStatement pst = null;

        try {
        	con = getDbConnection();
            String sql = "INSERT INTO slot(event_id, slot_time) VALUES(?, ?)";
            pst = con.prepareStatement(sql);

            pst.setInt(1, slotBean.getEventId());
            pst.setString(2, slotBean.getSlotTime());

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

    public static List<SlotBean> getAllSlots() throws SQLException {
        List<SlotBean> slotList = new ArrayList<>();
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
        	con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM slot");
            rs = pst.executeQuery();

            while (rs.next()) {
                SlotBean slot = new SlotBean();
                slot.setSlotId(rs.getInt("slot_id"));
                slot.setEventId(rs.getInt("event_id"));
                slot.setSlotTime(rs.getString("slot_time"));

                slotList.add(slot);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }

        return slotList;
    }
    
 // --------------END----------------------------------------------------------------

 	// ---------------------------------fetchSlotById--------------------------------------
 	
    
    public static SlotBean fetchSlotById(int slotId) throws SQLException {
        SlotBean slotBean = null;
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            con = getDbConnection(); // reuse your DB connection method
            pst = con.prepareStatement("SELECT * FROM slot WHERE slot_id = ?");
            pst.setInt(1, slotId);

            rs = pst.executeQuery();

            if (rs.next()) {
                slotBean = new SlotBean();
                slotBean.setSlotId(rs.getInt("slot_id"));
                slotBean.setEventId(rs.getInt("event_id"));
                slotBean.setSlotTime(rs.getString("slot_time"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }

        return slotBean;
    }

 // --------------END----------------------------------------------------------------

 	// ---------------------------------update Slot--------------------------------------
 	
    
    public static boolean updateSlot(SlotBean slotBean) throws Exception {
        Connection con = null;
        PreparedStatement pst = null;
        boolean flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "UPDATE slot SET event_id = ?, slot_time = ? WHERE slot_id = ?"
            );

            pst.setInt(1, slotBean.getEventId());
            pst.setString(2, slotBean.getSlotTime());
            pst.setInt(3, slotBean.getSlotId());

            int rows = pst.executeUpdate();
            if (rows > 0) {
                flag = true; // update successful
            }

        } catch (SQLException sql) {
            sql.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }

        return flag;
    }
    
 // --------------END----------------------------------------------------------------

 	// ---------------------------------deleteSlot--------------------------------------
 	
    
    public static boolean deleteSlot(int slotId) throws Exception {
        Connection con = null;
        PreparedStatement pst = null;
        boolean flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement("DELETE FROM slot WHERE slot_id = ?");
            pst.setInt(1, slotId);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                flag = true; // delete successfull
            }
        } catch (SQLException sql) {
            sql.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }

        return flag;
    }

 // ---------------------------------------end-------------------------------

}
