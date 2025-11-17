trigger InvoiceTrigger on Invoice__c (after insert) {
    if (Trigger.isAfter && Trigger.isInsert) {
        InvoiceTriggerHandler.afterInsert(Trigger.new);
    }
}