@isTest
public class TestDriveTriggerHandleremailTest {
    @isTest
    static void testHandleAfterInsert() {
        // Create a test drive record
        Test_Drive__c testDrive = new Test_Drive__c(
            Email__c = 'test@example.com',
            Customer_Name__c = 'John Doe',
            Date_And_Time__c = DateTime.now().addDays(1)
        );
        
        Test.startTest();
        insert testDrive;
        Test.stopTest();
        
        // Verify that the email was sent
        Integer emailInvocations = Limits.getEmailInvocations();
        System.assertEquals(1, emailInvocations);
        
        // Optionally, you can use a mock to verify the email content if needed
    }
}