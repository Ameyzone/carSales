trigger DecreaseVehicleAvailability on Vehicle_Sales__c (after insert) {
    VehicleSalesTriggerHandler.decreaseVehicleAvailability(Trigger.new);
}