public class TestDriveTriggerHandleremail {
    public static void handleAfterInsert(List<Test_Drive__c> newTestDrives) {
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();
        
        for (Test_Drive__c testDrive : newTestDrives) {
            if (testDrive.Email__c != null) {
                Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                email.setToAddresses(new String[] {testDrive.Email__c});
                email.setSubject('Test Drive Confirmation');
                
                // Construct the email body
                String emailBody = 'Dear ' + testDrive.Customer_Name__c + ',\n\n' +
                                   'Thank you for booking a test drive with us!\n\n' +
                                   'Here are the details of your scheduled test drive:\n' +
                                   'Date & Time : ' + testDrive.Date_And_Time__c + '\n\n' +
                                   'If you have any questions, feel free to contact us at our toll-free number: 1-800-123-4567.\n\n' +
                                   'We look forward to seeing you!\n\n' +
                                   'Best regards,\n' +
                                   'Your Company Name';
                
                email.setPlainTextBody(emailBody);
                emails.add(email);
            }
        }
        
        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    }
}