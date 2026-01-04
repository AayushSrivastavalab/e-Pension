<%@ page import="java.sql.*" %>
<%
  String url = "jdbc:oracle:thin:@localhost:1521/orclpdb";
  String user = "demo";
  String pass = "demo";

  Connection conn = null;
  Statement stmt = null;
  ResultSet rs = null;
  try {
    Class.forName("oracle.jdbc.OracleDriver");
    conn = DriverManager.getConnection(url, user, pass);
    String sql = "SELECT NAME, DOB, PHONE, EMAIL, ADDRESS FROM user_mast";
    stmt = conn.createStatement();
    rs = stmt.executeQuery(sql);
    while (rs.next()) {
      System.out.println("Name: " + rs.getString("NAME"));
      System.out.println("DOB: " + rs.getString("DOB"));
      System.out.println("Phone: " + rs.getString("PHONE"));
      System.out.println("Email: " + rs.getString("EMAIL"));
      System.out.println("Address: " + rs.getString("ADDRESS"));
    }
  } catch (Exception e) {
    e.printStackTrace();
  } finally {
    if (rs != null) try { rs.close(); } catch (Exception ignored) {}
    if (stmt != null) try { stmt.close(); } catch (Exception ignored) {}
    if (conn != null) try { conn.close(); } catch (Exception ignored) {}
  }
%>
