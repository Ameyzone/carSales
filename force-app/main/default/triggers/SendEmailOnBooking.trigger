trigger SendEmailOnBooking on Vehicle_Booking__c (after insert) {
    List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

    try {
        for (Vehicle_Booking__c booking : Trigger.new) {
            if (booking.Customer_Email__c != null && booking.Customer__c != null) {
                // Create a new email message
                Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                
                // Set the recipient
                email.setToAddresses(new String[] {booking.Customer_Email__c});
                
                // Set the subject
                email.setSubject('Your Vehicle Booking Confirmation');
                
                // Set the email body
                String body = 'Dear ' + booking.Customer__r.Name + ',\n\n' +
                              'Thank you for booking with us. Your booking details are as follows:\n\n' +
                              'Booking ID: ' + booking.Id + '\n' +
                              'Vehicle: ' + booking.Vehicle__r.Name + '\n' +
                              'Booking Date: ' + booking.Booking_Date__c + '\n\n' +
                              'We look forward to serving you.\n\n' +
                              'Best regards,\n' +
                              'Your Company Name';
                email.setPlainTextBody(body);
                
                // Set the target object ID (the recipient's contact ID)
                email.setTargetObjectId(booking.Customer__c);
                
                // Set the what ID (the ID of the Vehicle Booking record)
                email.setWhatId(booking.Id);
                
                // Opt out of saving as an activity
                email.setSaveAsActivity(false);
                
                // Add the email to the list
                emails.add(email);
            } else {
                System.debug('Missing Customer Email or Customer ID for booking: ' + booking.Id);
            }
        }

        // Send the emails
        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    } catch (Exception e) {
        System.debug('Error sending email: ' + e.getMessage());
    }
}