trigger TestDriveTrigger on Test_Drive__c (before insert) {
    if (Trigger.isBefore && Trigger.isInsert) {
        TestDriveTriggerHandler.validateDateTime(Trigger.new);
    }
}