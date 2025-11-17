@istest
public class TestDriveTriggertest {

    
    @isTest
    static void testPastDateFailure() {
        // Create a Test Drives record with a past date and time
        Test_Drive__c testDriveWithPastDate = new Test_Drive__c(
            Date_And_Time__c = DateTime.now().addDays(-1)
        );

        // Try inserting the record, expecting it to fail
        Test.startTest();
        try {
            insert testDriveWithPastDate;
            // If no exception, trigger didn't work as expected
            System.assert(false, 'Expected an error when inserting a record with a past date');
        } catch (DmlException e) {
            // Confirm the error message is as expected
            System.assert(e.getMessage().contains('Date and Time cannot be set to a past date and time'), 
                'Unexpected error message: ' + e.getMessage());
        }
        Test.stopTest();
    }

    @isTest
    static void testFutureDateSuccess() {
        // Create a Test Drives record with a future date and time
        Test_Drive__c testDriveWithFutureDate = new Test_Drive__c(
            Date_And_Time__c = DateTime.now().addDays(1)
        );

        // Attempt to insert and expect no error
        Test.startTest();
        insert testDriveWithFutureDate;
        Test.stopTest();

        // Confirm the record was inserted
        System.assertNotEquals(null, testDriveWithFutureDate.Id, 
            'Record with a future date should have been inserted successfully');
    }
}