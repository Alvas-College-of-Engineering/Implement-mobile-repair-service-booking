package servlet;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Booking;

@WebServlet("/ViewBookingsServlet")
public class ViewBookingsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String searchName = request.getParameter("search");

        ArrayList<Booking> fullList   = BookingServlet.bookingList;
        ArrayList<Booking> resultList = new ArrayList<>();

        if (searchName != null && !searchName.trim().isEmpty()) {
            // Filter bookings whose name contains the search text (case-insensitive)
            for (Booking b : fullList) {
                if (b.getCustomerName().toLowerCase()
                        .contains(searchName.trim().toLowerCase())) {
                    resultList.add(b);
                }
            }
            request.setAttribute("searchQuery", searchName.trim());
        } else {
            // No search — show all bookings
            resultList = fullList;
        }

        request.setAttribute("bookings", resultList);
        RequestDispatcher rd = request.getRequestDispatcher("view.jsp");
        rd.forward(request, response);
    }
}
