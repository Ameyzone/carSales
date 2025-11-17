public class TestDriveTriggerHandler {
    public static void validateDateTime(List<Test_Drive__c> testDrives) {
        // Get the current date and time
        DateTime currentDateTime = DateTime.now();
        
        for (Test_Drive__c td : testDrives) {
            if (td.Date_And_Time__c != null && td.Date_And_Time__c < currentDateTime) {
                td.addError('Date and Time cannot be set to a past date and time.');
            }
        }
    }
}