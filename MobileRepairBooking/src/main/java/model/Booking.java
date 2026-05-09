package model;

public class Booking {

    // Auto-incremented booking ID counter (shared across all bookings)
    private static int counter = 1000;

    private int    bookingId;
    private String customerName;
    private String deviceType;
    private String issueDescription;
    private String appointmentDate;
    private String status;

    public Booking(String customerName, String deviceType,
                   String issueDescription, String appointmentDate) {
        this.bookingId        = ++counter;   // e.g. 1001, 1002, 1003...
        this.customerName     = customerName;
        this.deviceType       = deviceType;
        this.issueDescription = issueDescription;
        this.appointmentDate  = appointmentDate;
        this.status           = "Pending";
    }

    public int    getBookingId()        { return bookingId; }
    public String getCustomerName()     { return customerName; }
    public String getDeviceType()       { return deviceType; }
    public String getIssueDescription() { return issueDescription; }
    public String getAppointmentDate()  { return appointmentDate; }
    public String getStatus()           { return status; }
    public void   setStatus(String s)   { this.status = s; }
}
