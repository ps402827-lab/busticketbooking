<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Success</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        .card { max-width: 560px; border:1px solid #ddd; padding:20px; border-radius:8px; }
        .ok { color: #0a8a3a; }
        a { text-decoration:none; color:#0b74de; }
        .summary { margin-top: 10px; font-size: 18px; }
    </style>
</head>
<body>
    <h2 class="ok">✔ Booking Confirmed!</h2>
    <div class="card">
        <p class="summary">Your total payable amount is: <b>₹${total}</b></p>
        <p>Thank you for booking with us.</p>
        <p><a href="index.jsp">Back to Home</a> &nbsp; | &nbsp; <a href="booking.jsp">Book Another Ticket</a></p>
    </div>
</body>
</html>