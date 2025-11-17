@isTest
public class UpdateBookingStatusTest {
    @isTest
    static void testUpdateBookingStatus() {
        // Create a test contact
        Contact testContact = new Contact(LastName = 'Test');
        insert testContact;

        // Create test data with the required Contact__c field
        Vehicle_Booking__c booking1 = new Vehicle_Booking__c(Contact__c = testContact.Id);
        Vehicle_Booking__c booking2 = new Vehicle_Booking__c(Contact__c = testContact.Id);
        insert new List<Vehicle_Booking__c>{booking1, booking2};

        // Create invoices related to the bookings
        Invoice__c invoice1 = new Invoice__c(Vehicle_Booking__c = booking1.Id);
        Invoice__c invoice2 = new Invoice__c(Vehicle_Booking__c = booking2.Id);
        insert new List<Invoice__c>{invoice1, invoice2};

        // Retrieve the updated bookings
        List<Vehicle_Booking__c> updatedBookings = [SELECT Id, Booking_Status__c FROM Vehicle_Booking__c WHERE Id IN :new Set<Id>{booking1.Id, booking2.Id}];

        // Verify the Booking Status field is updated to 'Confirmed'
        for (Vehicle_Booking__c booking : updatedBookings) {
            System.assertEquals('Confirmed', booking.Booking_Status__c);
        }
    }
}