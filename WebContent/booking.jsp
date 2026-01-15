<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    String url = "jdbc:mysql://localhost:3306/bus_db?useSSL=false&serverTimezone=UTC";
    String user = "root";          // <-- change
    String pass = "123456";  // <-- change

    String busIdParam = request.getParameter("bus_id");
    Integer selBusId = null;
    try { if (busIdParam != null) selBusId = Integer.valueOf(busIdParam); } catch(Exception ignored){}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Ticket</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        .card { max-width: 560px; border:1px solid #ddd; padding:20px; border-radius:8px; }
        label { display:block; margin-top:12px; }
        input[type="text"], input[type="number"], select { width:100%; padding:8px; margin-top:6px; }
        .btn { margin-top:16px; padding:10px 16px; border:0; background:#0b74de; color:#fff; border-radius:4px; cursor:pointer; }
        a { text-decoration:none; color:#0b74de; }
        .muted { color:#666; font-size: 13px; }
    </style>
    <script>
        function validateForm() {
            const name = document.getElementById('name').value.trim();
            const seats = parseInt(document.getElementById('seats').value, 10);
            if (!name) { alert("Please enter your name."); return false; }
            if (!seats || seats < 1) { alert("Please enter seats (>=1)."); return false; }
            return true;
        }
    </script>
</head>
<body>
    <a href="index.jsp">&laquo; Back to Home</a>
    <h2>Book Your Bus Ticket</h2>

    <div class="card">
        <form action="BookServlet" method="post" onsubmit="return validateForm();">
            <label for="name">Passenger Name</label>
            <input type="text" id="name" name="name" required>

            <label for="bus_id">Select Bus</label>
            <select id="bus_id" name="bus_id" required>
                <%
                    Connection con = null; PreparedStatement ps = null; ResultSet rs = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        con = DriverManager.getConnection(url, user, pass);
                        ps = con.prepareStatement("SELECT bus_id, bus_name, source, destination, seats, price FROM buses ORDER BY bus_id");
                        rs = ps.executeQuery();
                        while (rs.next()) {
                            int bid = rs.getInt("bus_id");
                            String bname = rs.getString("bus_name");
                            String src = rs.getString("source");
                            String dst = rs.getString("destination");
                            int seatsAvail = rs.getInt("seats");
                            double price = rs.getDouble("price");
                            boolean disabled = seatsAvail <= 0;
                %>
                    <option value="<%= bid %>"
                        <%= (selBusId!=null && selBusId==bid ? "selected" : "") %>
                        <%= (disabled ? "disabled" : "") %>>
                        <%= bname %> (<%= src %> → <%= dst %>) | Seats: <%= seatsAvail %> | ₹<%= String.format("%.2f", price) %>/seat
                    </option>
                <%
                        }
                    } catch (Exception e) {
                %>
                    </select>
                    <p style="color:red;">Error loading bus list: <%= e.getMessage() %></p>
                <%
                    } finally {
                        try { if (rs!=null) rs.close(); } catch(Exception ig){}
                        try { if (ps!=null) ps.close(); } catch(Exception ig){}
                        try { if (con!=null) con.close(); } catch(Exception ig){}
                    }
                %>

            <label for="seats">Number of Seats</label>
            <input type="number" id="seats" name="seats" min="1" required>

            <button type="submit" class="btn">Book Ticket</button>
        </form>
        <p class="muted">Note: Availability is checked again on the server at the time of booking.</p>
    </div>
</body>
</html>