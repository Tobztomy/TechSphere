<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    boolean flag = false;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/techsphere_demo?useSSL=false", "root", "tobztomy");

        PreparedStatement ps = con.prepareStatement("SELECT * FROM user WHERE user_name=? AND user_password=?");
        ps.setString(1, username);
        ps.setString(2, password);

        
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            flag = true;
        }

        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    if (flag) {
        response.sendRedirect("home.html");   
    } else {
        response.sendRedirect("index.html");   
    }
%>
