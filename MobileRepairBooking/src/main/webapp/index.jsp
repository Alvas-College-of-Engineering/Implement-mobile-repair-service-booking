<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate" %>
<%
    // Get today's date on the server to set as minimum date
    String today = LocalDate.now().toString(); // gives "2025-06-10" format
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mobile Repair Service - Book Appointment</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f4f8;
               display: flex; justify-content: center; align-items: center;
               min-height: 100vh; margin: 0; padding: 20px; box-sizing: border-box; }

        .container { background: white; padding: 40px; border-radius: 12px;
                     box-shadow: 0 4px 15px rgba(0,0,0,0.1); width: 440px; }

        .header { text-align: center; margin-bottom: 28px; }
        .header h1 { color: #2c3e50; margin: 0 0 6px; font-size: 24px; }
        .header p  { color: #7f8c8d; margin: 0; font-size: 14px; }

        .nav-btns { display: flex; gap: 10px; margin-bottom: 28px; }
        .nav-btn { flex: 1; padding: 10px; text-align: center; border-radius: 6px;
                   font-size: 13px; font-weight: bold; text-decoration: none;
                   border: 2px solid #3498db; color: #3498db; background: white; }
        .nav-btn:hover { background: #eaf4fb; }

        label { display: block; margin-bottom: 5px; font-weight: bold;
                color: #34495e; font-size: 14px; }
        input, select, textarea {
            width: 100%; padding: 10px; margin-bottom: 6px;
            border: 1px solid #bdc3c7; border-radius: 5px;
            font-size: 14px; box-sizing: border-box; }
        textarea { resize: vertical; min-height: 80px; }
        input:focus, select:focus, textarea:focus { border-color: #3498db; outline: none; }

        /* Red border when input is invalid */
        input:invalid, select:invalid { border-color: #e74c3c; }

        .field-hint { font-size: 12px; color: #aaa; margin-bottom: 14px; display: block; }
        .error-msg  { font-size: 12px; color: #e74c3c; margin-bottom: 14px; display: none; }

        .submit-btn { width: 100%; padding: 12px; background: #2ecc71; color: white;
                      border: none; border-radius: 6px; font-size: 16px;
                      font-weight: bold; cursor: pointer; margin-top: 6px; }
        .submit-btn:hover { background: #27ae60; }

        /* Server-side error banner */
        .error-banner { background: #fadbd8; color: #c0392b; padding: 12px 16px;
                        border-radius: 6px; margin-bottom: 20px; font-size: 14px;
                        border-left: 4px solid #e74c3c; }

        .divider { border: none; border-top: 1px solid #ecf0f1; margin: 24px 0; }
        .bottom-link { text-align: center; font-size: 12px; color: #aaa; }
        .bottom-link a { color: #95a5a6; text-decoration: none; }
        .bottom-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<div class="container">

    <div class="header">
        <h1>📱 Mobile Repair Service</h1>
        <p>Book your device repair appointment</p>
    </div>

    <div class="nav-btns">
        <a href="ViewBookingsServlet" class="nav-btn">📋 View All Bookings</a>
    </div>

    <%-- Show error from server-side validation if any --%>
    <% if ("pastdate".equals(request.getParameter("error"))) { %>
        <div class="error-banner">
            ❌ Appointment date cannot be in the past. Please select today or a future date.
        </div>
    <% } %>

    <form action="BookingServlet" method="post" id="bookingForm">

        <label>Customer Name</label>
        <input type="text" name="customerName"
               placeholder="e.g. Rahul Sharma" required />
        <span class="field-hint">Enter your full name</span>

        <label>Device Type</label>
        <select name="deviceType" required>
            <option value="">-- Select Device --</option>
            <option value="Mobile">Mobile</option>
            <option value="Tablet">Tablet</option>
            <option value="Laptop">Laptop</option>
        </select>
        <span class="field-hint">Select the device to be repaired</span>

        <label>Issue Description</label>
        <textarea name="issueDescription"
                  placeholder="e.g. Screen is cracked, battery not charging..."
                  required></textarea>
        <span class="field-hint">Describe the problem clearly</span>

        <label>Appointment Date</label>
        <%-- min="<%= today %>" prevents selecting past dates in the calendar --%>
        <input type="date" name="appointmentDate"
               id="appointmentDate"
               min="<%= today %>"
               required />
        <span class="error-msg" id="dateError">
            ❌ Please select today or a future date.
        </span>
        <span class="field-hint">Earliest available: today (<%= today %>)</span>

        <button type="submit" class="submit-btn">📅 Book Appointment</button>
    </form>

    <hr class="divider" />
    

</div>

<script>
    // Extra JavaScript validation before form submits
    document.getElementById("bookingForm").addEventListener("submit", function(e) {
        var dateInput = document.getElementById("appointmentDate");
        var today     = new Date().toISOString().split("T")[0]; // "2025-06-10"
        var selected  = dateInput.value;

        if (selected < today) {
            e.preventDefault(); // Stop form from submitting
            document.getElementById("dateError").style.display = "block";
            dateInput.style.borderColor = "#e74c3c";
        }
    });

    // Hide error message as soon as user picks a new date
    document.getElementById("appointmentDate").addEventListener("change", function() {
        document.getElementById("dateError").style.display = "none";
        this.style.borderColor = "#bdc3c7";
    });
</script>

</body>
</html>
