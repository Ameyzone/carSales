trigger TestDriveTriggeremail on Test_Drive__c (before insert) {

    if (Trigger.isbefore && Trigger.isInsert) {
        TestDriveTriggerHandleremail.handleAfterInsert(Trigger.new);
    }
}