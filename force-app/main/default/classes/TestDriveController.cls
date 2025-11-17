public with sharing class TestDriveController {
    @AuraEnabled
    public static void createTestDriveAndContact(Test_Drive__c testDrive, String lastName, String email, String accountId) {
        try {
            // Insert Test Drive record
            insert testDrive;

            // Create Contact record
            Contact contact = new Contact(
                LastName = lastName,
                Email = email,
                AccountId = accountId
            );
            insert contact;
        } catch (Exception e) {
            throw new AuraHandledException('Error creating records: ' + e.getMessage());
        }
    }
}