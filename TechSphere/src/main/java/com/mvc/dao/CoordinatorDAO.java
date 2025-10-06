package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mvc.beans.CoordinatorBean;

public class CoordinatorDAO {
	static Connection con = null;
	static PreparedStatement pst = null;
	static ResultSet rs = null;
	static boolean flag = false;
	
	// --------------START------get connection---------------
	/*
	*
	* @author Tobin
	* @Date 20.09.2025
	* @version 1.0
	* @purpose : DAO/class for Coordinator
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

	
	public static boolean insertCoordinator(CoordinatorBean coordinatorBean) throws SQLException {
        boolean flag = false;
        Connection con = null;
        PreparedStatement pst = null;

        try {
            con = getDbConnection();
            String sql = "INSERT INTO coordinator (coordinator_name, coordinator_email, coordinator_contact_number, event_id) VALUES (?,?,?,?)";
            pst = con.prepareStatement(sql);

            pst.setString(1, coordinatorBean.getCoordinatorName());
            pst.setString(2, coordinatorBean.getCoordinatorEmail());
            pst.setString(3, coordinatorBean.getCoordinatorContactNumber());
            pst.setInt(4, coordinatorBean.getEventId()); // foreign key to event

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

    public static List<CoordinatorBean> getAllCoordinators() throws SQLException {
        List<CoordinatorBean> coordinatorList = new ArrayList<>();
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM coordinator");
            rs = pst.executeQuery();

            while (rs.next()) {
                CoordinatorBean coordinator = new CoordinatorBean();
                coordinator.setCoordinatorId(rs.getInt("coordinator_id"));
                coordinator.setCoordinatorName(rs.getString("coordinator_name"));
                coordinator.setCoordinatorEmail(rs.getString("coordinator_email"));
                coordinator.setCoordinatorContactNumber(rs.getString("coordinator_contact_number"));
                coordinator.setEventId(rs.getInt("event_id")); // map to event

                coordinatorList.add(coordinator);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBDAO.dbClose();
        }

        return coordinatorList;
    }
    
 // --------------END----------------------------------------------------------------

 	// ---------------------------------fetchCoordinatorById--------------------------------------
 	
    public static CoordinatorBean fetchCoordinatorById(CoordinatorBean coordinatorBean) throws SQLException {
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM coordinator WHERE coordinator_id = ?");
            pst.setInt(1, coordinatorBean.getCoordinatorId());

            rs = pst.executeQuery();

            if (rs.next()) {
                coordinatorBean.setCoordinatorId(rs.getInt("coordinator_id"));
                coordinatorBean.setCoordinatorName(rs.getString("coordinator_name"));
                coordinatorBean.setCoordinatorEmail(rs.getString("coordinator_email"));
                coordinatorBean.setCoordinatorContactNumber(rs.getString("coordinator_contact_number"));
                coordinatorBean.setEventId(rs.getInt("event_id"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return coordinatorBean;
    }

 // --------------END----------------------------------------------------------------

 	// ---------------------------------update Coordinator--------------------------------------
 	
    public static boolean updateCoordinator(CoordinatorBean coordinatorBean) throws Exception {
        Connection con = null;
        PreparedStatement pst = null;
        boolean flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "UPDATE coordinator SET coordinator_name = ?, coordinator_email = ?, coordinator_contact_number = ?, event_id = ? WHERE coordinator_id = ?"
            );

            pst.setString(1, coordinatorBean.getCoordinatorName());
            pst.setString(2, coordinatorBean.getCoordinatorEmail());
            pst.setString(3, coordinatorBean.getCoordinatorContactNumber());
            pst.setInt(4, coordinatorBean.getEventId());
            pst.setInt(5, coordinatorBean.getCoordinatorId());

            pst.executeUpdate();
            flag = true;

        } catch (SQLException sql) {
            sql.printStackTrace();
        }
        return flag;
    }

 // --------------END----------------------------------------------------------------

 	// ---------------------------------deleteCoordinatorById--------------------------------------
 	
    public static boolean deleteCoordinatorById(CoordinatorBean coordinatorBean) throws Exception {
        Connection con = null;
        PreparedStatement pst = null;
        boolean flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement("DELETE FROM coordinator WHERE coordinator_id = ?");
            pst.setInt(1, coordinatorBean.getCoordinatorId());
            pst.executeUpdate();
            flag = true;
        } catch (SQLException sql) {
            sql.printStackTrace();
        }
        return flag;
    }
 // ---------------------------------------end-------------------------------

}
