trigger UpdateBookingStatus on Invoice__c (after insert) {
     if (Trigger.isAfter && Trigger.isInsert) {
    	InvoiceTriggerHandler.updateBookingStatus(Trigger.new);
     }
}