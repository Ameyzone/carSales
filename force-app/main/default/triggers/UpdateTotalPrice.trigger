trigger UpdateTotalPrice on Vehicle_Booking__c (before insert, before update) {
    Set<Id> vehicleIds = new Set<Id>();
    
    // Collect all Vehicle IDs from the Vehicle Booking records
    for (Vehicle_Booking__c booking : Trigger.new) {
        if (booking.Vehicle__c != null) {
            vehicleIds.add(booking.Vehicle__c);
        }
    }
    
    // Query the Vehicle records to get the On Road Price
    Map<Id, Vehicle__c> vehicleMap = new Map<Id, Vehicle__c>(
        [SELECT Id, On_Road_Price__c FROM Vehicle__c WHERE Id IN :vehicleIds]
    );
    
    // Update the Total Price Value in Vehicle Booking records
    for (Vehicle_Booking__c booking : Trigger.new) {
        if (booking.Vehicle__c != null && vehicleMap.containsKey(booking.Vehicle__c)) {
            booking.Total_Price_Value__c = vehicleMap.get(booking.Vehicle__c).On_Road_Price__c;
        }
    }
}