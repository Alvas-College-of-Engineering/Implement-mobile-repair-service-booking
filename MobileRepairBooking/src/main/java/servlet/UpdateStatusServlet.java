package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Booking;

@WebServlet("/UpdateStatusServlet")
public class UpdateStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get the bookingId and new status from the form
        int    bookingId = Integer.parseInt(request.getParameter("bookingId"));
        String newStatus = request.getParameter("status");

        // Loop through the list and find the booking with matching ID
        for (Booking b : BookingServlet.bookingList) {
            if (b.getBookingId() == bookingId) {
                b.setStatus(newStatus);
                break;
            }
        }

        response.sendRedirect("ViewBookingsServlet");
    }
}
