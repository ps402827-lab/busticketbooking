<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String url = "jdbc:mysql://localhost:3306/bus_db?useSSL=false&serverTimezone=UTC";
    String user = "root";          
    String pass = "123456";  

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Bus Ticket Booking System</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 12px; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        th { background: #f5f5f5; }
        .btn { padding: 6px 12px; border: 0; background: #0b74de; color: #fff; cursor: pointer; border-radius: 4px; }
        .btn[disabled] { background: #aaa; cursor: not-allowed; }
        header { display:flex; justify-content:space-between; align-items:center; }
        .small { color:#666; font-size: 13px; }
    </style>
</head>
<body>
<header>
    <h1>Welcome to Bus Ticket Booking</h1>
    <div class="small">Home &raquo; Bus List</div>
</header>

<p>Choose a bus and click <b>Book</b> to proceed.</p>

<table>
    <tr>
        <th>#</th>
        <th>Bus</th>
        <th>Route</th>
        <th>Available Seats</th>
        <th>Price (₹)</th>
        <th>Action</th>
    </tr>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);
        ps = con.prepareStatement("SELECT bus_id, bus_name, source, destination, seats, price FROM buses ORDER BY bus_id");
        rs = ps.executeQuery();
        int i = 1;
        while (rs.next()) {
            int busId = rs.getInt("bus_id");
            String nameB = rs.getString("bus_name");
            String src = rs.getString("source");
            String dst = rs.getString("destination");
            int seats = rs.getInt("seats");
            double price = rs.getDouble("price");
%>
    <tr>
        <td><%= i++ %></td>
        <td><%= nameB %></td>
        <td><%= src %> &rarr; <%= dst %></td>
        <td><%= seats %></td>
        <td><%= String.format("%.2f", price) %></td>
        <td>
            <form action="booking.jsp" method="get" style="margin:0;">
                <input type="hidden" name="bus_id" value="<%= busId %>">
                <button type="submit" class="btn" <%= (seats<=0 ? "disabled" : "") %>>Book</button>
            </form>
        </td>
    </tr>
<%
        }
    } catch (Exception e) {
%>
    <tr><td colspan="6" style="color:red;">Error: <%= e.getMessage() %></td></tr>
<%
    } finally {
        try { if (rs!=null) rs.close(); } catch(Exception ig){}
        try { if (ps!=null) ps.close(); } catch(Exception ig){}
        try { if (con!=null) con.close(); } catch(Exception ig){}
    }
%>
</table>

<p class="small" style="margin-top:16px;">
    Tip: After booking, seat availability updates immediately. Refresh if needed.
</p>
</body>
</html>