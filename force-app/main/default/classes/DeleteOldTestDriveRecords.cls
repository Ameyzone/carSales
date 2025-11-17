public class DeleteOldTestDriveRecords implements Schedulable {
    public void execute(SchedulableContext sc) {
        // Query for Test Drive records older than one month with empty Customer_Rating__c
        List<Test_Drive__c> recordsToDelete = [SELECT Id FROM Test_Drive__c 
                                               WHERE CreatedDate <= :System.today().addMonths(-1) 
                                               AND Customer_Rating__c = null];
        // Delete the records
        if (!recordsToDelete.isEmpty()) {
            delete recordsToDelete;
        }
    }
}