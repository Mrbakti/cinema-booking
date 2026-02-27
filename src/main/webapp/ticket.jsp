<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Session деректерін тексеру
    String movie = (String) session.getAttribute("movie");
    String cinema = (String) session.getAttribute("cinema");
    String[] seats = (String[]) session.getAttribute("seats");
    String bookingId = (String) session.getAttribute("bookingId");
    String bookingDate = (String) session.getAttribute("bookingDate");

    // Егер деректер жоқ болса, басты бетке қайтару
    if (movie == null || cinema == null || seats == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    // Орындарды String-ке айналдыру
    String seatsStr = String.join(", ", seats);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }

        .ticket-container {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            position: relative;
        }

        .ticket-header {
            text-align: center;
            border-bottom: 2px dashed #ccc;
            padding-bottom: 20px;
            margin-bottom: 25px;
        }

        .ticket-header h1 {
            color: #2196F3;
            margin: 0;
            font-size: 28px;
        }

        .ticket-header .emoji {
            font-size: 50px;
            margin-bottom: 10px;
        }

        .success-message {
            background: #4CAF50;
            color: white;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 25px;
            font-size: 18px;
        }

        .ticket-info {
            margin: 15px 0;
            padding: 12px;
            background: #f5f5f5;
            border-radius: 8px;
            border-left: 4px solid #2196F3;
        }

        .ticket-info strong {
            display: inline-block;
            width: 120px;
            color: #555;
        }

        .ticket-info span {
            color: #000;
            font-size: 16px;
        }

        .booking-id {
            text-align: center;
            margin: 25px 0;
            padding: 15px;
            background: #fff3cd;
            border: 2px dashed #ffc107;
            border-radius: 8px;
        }

        .booking-id strong {
            color: #856404;
            font-size: 14px;
        }

        .booking-id .id {
            display: block;
            font-size: 24px;
            font-weight: bold;
            color: #ff9800;
            margin-top: 5px;
            letter-spacing: 2px;
        }

        .buttons {
            display: flex;
            gap: 10px;
            margin-top: 25px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            display: block;
        }

        .btn-primary {
            background: #2196F3;
            color: white;
        }

        .btn-primary:hover {
            background: #0b7dda;
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #545b62;
        }

        .note {
            margin-top: 25px;
            padding: 15px;
            background: #e3f2fd;
            border-radius: 8px;
            font-size: 13px;
            color: #1565c0;
            text-align: center;
        }

        @media print {
            body {
                background: white;
            }
            .buttons {
                display: none;
            }
        }
    </style>
</head>
<body>
    <div class="ticket-container">
        <div class="ticket-header">
            <div class="emoji">🎟️</div>
            <h1>Cinema Ticket</h1>
        </div>

        <div class="success-message">
            ✓ Booking Confirmed Successfully!
        </div>

        <div class="ticket-info">
            <strong>Movie:</strong>
            <span><%= movie %></span>
        </div>

        <div class="ticket-info">
            <strong>Cinema:</strong>
            <span><%= cinema %></span>
        </div>

        <div class="ticket-info">
            <strong>Seats:</strong>
            <span><%= seatsStr %></span>
        </div>

        <div class="ticket-info">
            <strong>Date & Time:</strong>
            <span><%= bookingDate %></span>
        </div>

        <div class="booking-id">
            <strong>YOUR BOOKING ID</strong>
            <span class="id"><%= bookingId %></span>
        </div>

        <div class="note">
            📱 Please save this booking ID. Show it at the cinema entrance.
        </div>

        <div class="buttons">
            <button class="btn btn-primary" onclick="window.print()">🖨️ Print Ticket</button>
            <a href="index.jsp" class="btn btn-secondary">🏠 Back to Home</a>
        </div>
    </div>
</body>
</html>
