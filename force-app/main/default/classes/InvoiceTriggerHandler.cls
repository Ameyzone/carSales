public class InvoiceTriggerHandler {
    public static void updateBookingStatus(List<Invoice__c> invoices) {
        // Collect the IDs of the related Vehicle Booking records
        Set<Id> bookingIds = new Set<Id>();
        for (Invoice__c invoice : invoices) {
            if (invoice.Vehicle_Booking__c != null) {
                bookingIds.add(invoice.Vehicle_Booking__c);
            }
        }

        // Query the related Vehicle Booking records
        List<Vehicle_Booking__c> bookings = [SELECT Id, Booking_Status__c FROM Vehicle_Booking__c WHERE Id IN :bookingIds];

        // Update the Booking Status field
        for (Vehicle_Booking__c booking : bookings) {
            booking.Booking_Status__c = 'Confirmed';
        }

        // Perform the update
        update bookings;
    }
}