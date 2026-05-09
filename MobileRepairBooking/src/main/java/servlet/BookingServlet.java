package servlet;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Booking;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    // static = shared memory that persists while server is on
    public static ArrayList<Booking> bookingList = new ArrayList<>();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Read form fields (names must match HTML name attributes)
        String name   = request.getParameter("customerName");
        String device = request.getParameter("deviceType");
        String issue  = request.getParameter("issueDescription");
        String date   = request.getParameter("appointmentDate");

        // Create and store new Booking
        bookingList.add(new Booking(name, device, issue, date));

        // Redirect browser to view all bookings
        response.sendRedirect("ViewBookingsServlet");
    }
}
