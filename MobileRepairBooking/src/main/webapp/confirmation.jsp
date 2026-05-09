<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Booking" %>
<%
    // Retrieve the booking object passed from BookingServlet
    Booking booking = (Booking) request.getAttribute("booking");

    // Safety check — if someone opens this page directly without booking
    if (booking == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Confirmed!</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f4f8;
               display: flex; justify-content: center; align-items: center;
               min-height: 100vh; margin: 0; }

        .card { background: white; border-radius: 12px; padding: 40px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.1); width: 440px; }

        /* Green checkmark circle at top */
        .check-circle { width: 72px; height: 72px; background: #d4edda;
                        border-radius: 50%; display: flex; align-items: center;
                        justify-content: center; margin: 0 auto 20px; font-size: 36px; }

        h2 { color: #155724; text-align: center; margin: 0 0 6px; font-size: 22px; }
        .subtitle { text-align: center; color: #7f8c8d; font-size: 14px; margin-bottom: 28px; }

        /* Booking ID badge */
        .booking-id-box { background: #1a3a5c; color: white; text-align: center;
                          border-radius: 8px; padding: 14px; margin-bottom: 24px; }
        .booking-id-box .label { font-size: 12px; opacity: 0.8; margin-bottom: 4px; }
        .booking-id-box .id    { font-size: 28px; font-weight: bold; letter-spacing: 2px; }

        /* Details table */
        .details { width: 100%; border-collapse: collapse; margin-bottom: 28px; }
        .details tr td { padding: 10px 0; border-bottom: 1px solid #ecf0f1; font-size: 14px; }
        .details tr:last-child td { border-bottom: none; }
        .details .key   { color: #7f8c8d; width: 45%; }
        .details .value { color: #2c3e50; font-weight: bold; }

        /* Status pill */
        .status-pending { display: inline-block; background: #fef3cd; color: #856404;
                          padding: 3px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; }

        /* Buttons */
        .btn-primary { display: block; width: 100%; padding: 12px; background: #2ecc71;
                       color: white; border: none; border-radius: 6px; font-size: 15px;
                       font-weight: bold; cursor: pointer; text-align: center;
                       text-decoration: none; box-sizing: border-box; margin-bottom: 10px; }
        .btn-primary:hover { background: #27ae60; }

        .btn-secondary { display: block; width: 100%; padding: 11px; background: white;
                         color: #3498db; border: 2px solid #3498db; border-radius: 6px;
                         font-size: 15px; font-weight: bold; cursor: pointer; text-align: center;
                         text-decoration: none; box-sizing: border-box; }
        .btn-secondary:hover { background: #eaf4fb; }

        .note { text-align: center; font-size: 12px; color: #aaa; margin-top: 16px; }
    </style>
</head>
<body>
<div class="card">

    <div class="check-circle">✅</div>
    <h2>Booking Confirmed!</h2>
    <p class="subtitle">Your repair appointment has been booked successfully.</p>

    <!-- Booking ID shown prominently -->
    <div class="booking-id-box">
        <div class="label">YOUR BOOKING ID</div>
        <div class="id">#<%= booking.getBookingId() %></div>
    </div>

    <!-- Booking details summary -->
    <table class="details">
        <tr>
            <td class="key">Customer Name</td>
            <td class="value"><%= booking.getCustomerName() %></td>
        </tr>
        <tr>
            <td class="key">Device Type</td>
            <td class="value"><%= booking.getDeviceType() %></td>
        </tr>
        <tr>
            <td class="key">Issue</td>
            <td class="value"><%= booking.getIssueDescription() %></td>
        </tr>
        <tr>
            <td class="key">Appointment Date</td>
            <td class="value"><%= booking.getAppointmentDate() %></td>
        </tr>
        <tr>
            <td class="key">Current Status</td>
            <td class="value"><span class="status-pending">Pending</span></td>
        </tr>
    </table>

    <!-- Action buttons -->
    <a href="ViewBookingsServlet" class="btn-primary">📋 View All Bookings</a>
    <a href="index.jsp"           class="btn-secondary">+ Book Another Appointment</a>

    <p class="note">Please note your Booking ID: <strong>#<%= booking.getBookingId() %></strong><br>
    You can use it to track your repair status.</p>

</div>
</body>
</html>
