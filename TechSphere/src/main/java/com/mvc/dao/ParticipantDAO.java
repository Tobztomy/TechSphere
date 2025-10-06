package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mvc.beans.ParticipantBean;

public class ParticipantDAO {
	
	static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;

 // --------------START------get connection---------------
    /*
	*
	* @author Tobin
	* @Date 19.09.2025
	* @version 1.0
	* @purpose : DAO/class for Participant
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

    
    public static boolean insertParticipant(ParticipantBean participant) throws SQLException {
        boolean flag = false;
        try {
            con = getDbConnection();
            String sql = "INSERT INTO participant(participant_name, participant_college, participant_department, participant_phone_number, participant_email, event_id) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";
            pst = con.prepareStatement(sql);

            pst.setString(1, participant.getParticipantName());
            pst.setString(2, participant.getParticipantCollege());
            pst.setString(3, participant.getParticipantDepartment());
            pst.setString(4, participant.getParticipantPhone());
            pst.setString(5, participant.getParticipantEmail());
            pst.setInt(6, participant.getEventId());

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

    public static List<ParticipantBean> getAllParticipants() throws SQLException {
        List<ParticipantBean> list = new ArrayList<>();
        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM participant");
            rs = pst.executeQuery();

            while (rs.next()) {
                ParticipantBean p = new ParticipantBean();
                p.setParticipantId(rs.getInt("participant_id"));
                p.setParticipantName(rs.getString("participant_name"));
                p.setParticipantCollege(rs.getString("participant_college"));
                p.setParticipantDepartment(rs.getString("participant_department"));
                p.setParticipantPhone(rs.getString("participant_phone_number"));
                p.setParticipantEmail(rs.getString("participant_email"));
                p.setEventId(rs.getInt("event_id"));
                list.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }
        return list;
    }

 // --------------END----------------------------------------------------------------

 	// ---------------------------------fetchParticipantById--------------------------------------
 	
    public static ParticipantBean fetchParticipantById(int participantId) throws SQLException {
        ParticipantBean p = null;
        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM participant WHERE participant_id = ?");
            pst.setInt(1, participantId);
            rs = pst.executeQuery();

            if (rs.next()) {
                p = new ParticipantBean();
                p.setParticipantId(rs.getInt("participant_id"));
                p.setParticipantName(rs.getString("participant_name"));
                p.setParticipantCollege(rs.getString("participant_college"));
                p.setParticipantDepartment(rs.getString("participant_department"));
                p.setParticipantPhone(rs.getString("participant_phone_number"));
                p.setParticipantEmail(rs.getString("participant_email"));
                p.setEventId(rs.getInt("event_id"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }
        return p;
    }

    // --------------END----------------------------------------------------------------

 	// ---------------------------------update Participant--------------------------------------
 	
    public static boolean updateParticipant(ParticipantBean participant) throws SQLException {
        boolean flag = false;
        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "UPDATE participant SET participant_name=?, participant_college=?, participant_department=?, participant_phone_number=?, participant_email=?, event_id=? WHERE participant_id=?"
            );

            pst.setString(1, participant.getParticipantName());
            pst.setString(2, participant.getParticipantCollege());
            pst.setString(3, participant.getParticipantDepartment());
            pst.setString(4, participant.getParticipantPhone());
            pst.setString(5, participant.getParticipantEmail());
            pst.setInt(6, participant.getEventId());
            pst.setInt(7, participant.getParticipantId());

            int rows = pst.executeUpdate();
            if (rows > 0) {
                flag = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }
        return flag;
    }

    // --------------END----------------------------------------------------------------

 	// ---------------------------------deleteParticipant--------------------------------------
 	
    public static boolean deleteParticipant(int participantId) throws SQLException {
        boolean flag = false;
        try {
            con = getDbConnection();
            pst = con.prepareStatement("DELETE FROM participant WHERE participant_id=?");
            pst.setInt(1, participantId);

            int rows = pst.executeUpdate();
            if (rows > 0) {
                flag = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }
        return flag;
    }
    
    // --------------END----------------------------------------------------------------

  	// ---------------------------------getParticipantsByEvent--------------------------------------
  	   public static List<ParticipantBean> getParticipantsByEvent(int eventId) throws SQLException {
        List<ParticipantBean> list = new ArrayList<>();
        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM participant WHERE event_id=?");
            pst.setInt(1, eventId);
            rs = pst.executeQuery();

            while (rs.next()) {
                ParticipantBean p = new ParticipantBean();
                p.setParticipantId(rs.getInt("participant_id"));
                p.setParticipantName(rs.getString("participant_name"));
                p.setParticipantCollege(rs.getString("participant_college"));
                p.setParticipantDepartment(rs.getString("participant_department"));
                p.setParticipantPhone(rs.getString("participant_phone_number"));
                p.setParticipantEmail(rs.getString("participant_email"));
                p.setEventId(rs.getInt("event_id"));
                list.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }
        return list;
    }
  	// ---------------------------------------end-------------------------------

}
