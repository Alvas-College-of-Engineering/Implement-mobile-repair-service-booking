<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList, model.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Bookings - Mobile Repair Service</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f4f8; padding: 40px; margin: 0; }
        h1   { color: #2c3e50; text-align: center; margin-bottom: 24px; }

        .search-form { display: flex; justify-content: center; gap: 8px; margin-bottom: 24px; }
        .search-form input { padding: 9px 14px; width: 280px; border: 1px solid #bdc3c7;
                             border-radius: 5px; font-size: 14px; }
        .search-form button { padding: 9px 18px; background: #2980b9; color: white;
                              border: none; border-radius: 5px; font-size: 14px; cursor: pointer; }
        .search-form button:hover { background: #1a6fa0; }
        .clear-link { padding: 9px 14px; background: #ecf0f1; color: #555;
                      border-radius: 5px; font-size: 14px; text-decoration: none; }
        .search-result-msg { text-align: center; margin-bottom: 16px; color: #555; font-size: 14px; }

        table { width: 100%; border-collapse: collapse; background: white;
                border-radius: 8px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        th { background: #2c3e50; color: white; padding: 13px 14px; text-align: left; font-size: 14px; }
        td { padding: 12px 14px; border-bottom: 1px solid #ecf0f1;
             color: #34495e; font-size: 14px; vertical-align: middle; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #f8f9fa; }

        .booking-id { background: #2c3e50; color: white; padding: 3px 9px;
                      border-radius: 12px; font-size: 12px; font-weight: bold; }

        .badge { padding: 4px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; }
        .badge-pending  { background: #fef3cd; color: #856404; }
        .badge-progress { background: #cce5ff; color: #004085; }
        .badge-done     { background: #d4edda; color: #155724; }

        .status-form { display: flex; align-items: center; gap: 6px; }
        .status-form select { padding: 5px 8px; border: 1px solid #bdc3c7;
                              border-radius: 4px; font-size: 12px; }
        .status-form button { padding: 5px 10px; background: #27ae60; color: white;
                              border: none; border-radius: 4px; font-size: 12px; cursor: pointer; }
        .status-form button:hover { background: #219a52; }

        .back-btn { display: inline-block; margin-bottom: 20px; padding: 10px 20px;
                    background: #3498db; color: white; text-decoration: none;
                    border-radius: 5px; font-size: 14px; font-weight: bold; }
        .no-bookings { text-align: center; padding: 40px; color: #7f8c8d; }
        .count-badge { display: inline-block; background: #e74c3c; color: white;
                       border-radius: 50%; width: 26px; height: 26px; text-align: center;
                       line-height: 26px; font-size: 13px; font-weight: bold; margin-left: 8px; }
    </style>
</head>
<body>

<a href="index.jsp" class="back-btn">← Book New Appointment</a>

<%
    ArrayList<Booking> bookings    = (ArrayList<Booking>) request.getAttribute("bookings");
    String             searchQuery = (String) request.getAttribute("searchQuery");
%>

<h1>All Repair Bookings
    <span class="count-badge"><%= bookings.size() %></span>
</h1>

<form action="ViewBookingsServlet" method="get" class="search-form">
    <input type="text" name="search"
           placeholder="Search by customer name..."
           value="<%= searchQuery != null ? searchQuery : "" %>" />
    <button type="submit">Search</button>
    <% if (searchQuery != null) { %>
        <a href="ViewBookingsServlet" class="clear-link">Clear</a>
    <% } %>
</form>

<% if (searchQuery != null) { %>
    <p class="search-result-msg">
        Showing <strong><%= bookings.size() %></strong>
        result(s) for &quot;<strong><%= searchQuery %></strong>&quot;
    </p>
<% } %>

<% if (bookings.isEmpty()) { %>
    <div class="no-bookings">
        <% if (searchQuery != null) { %>
            No bookings found for "<%= searchQuery %>".
            <a href="ViewBookingsServlet">Show all bookings</a>
        <% } else { %>
            No bookings yet. <a href="index.jsp">Book your first appointment!</a>
        <% } %>
    </div>
<% } else { %>
    <table>
        <thead>
            <tr>
                <th>Booking ID</th>
                <th>Customer Name</th>
                <th>Device</th>
                <th>Issue Description</th>
                <th>Date</th>
                <th>Status</th>
                <th>Update Status</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (Booking b : bookings) {
                String status    = b.getStatus();
                String badgeClass = "badge-pending";
                if      ("In Progress".equals(status)) badgeClass = "badge-progress";
                else if ("Done".equals(status))        badgeClass = "badge-done";
        %>
            <tr>
                <td><span class="booking-id">#<%= b.getBookingId() %></span></td>
                <td><%= b.getCustomerName() %></td>
                <td><%= b.getDeviceType() %></td>
                <td><%= b.getIssueDescription() %></td>
                <td><%= b.getAppointmentDate() %></td>
                <td><span class="badge <%= badgeClass %>"><%= status %></span></td>
                <td>
                    <%-- Pass bookingId (not index) so search doesn't break it --%>
                    <form action="UpdateStatusServlet" method="post" class="status-form">
                        <input type="hidden" name="bookingId" value="<%= b.getBookingId() %>" />
                        <select name="status">
                            <option value="Pending"     <%= "Pending".equals(status)     ? "selected" : "" %>>Pending</option>
                            <option value="In Progress" <%= "In Progress".equals(status) ? "selected" : "" %>>In Progress</option>
                            <option value="Done"        <%= "Done".equals(status)        ? "selected" : "" %>>Done</option>
                        </select>
                        <button type="submit">Save</button>
                    </form>
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>
<% } %>

</body>
</html>
