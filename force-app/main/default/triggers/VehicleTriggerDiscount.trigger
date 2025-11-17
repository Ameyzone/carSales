trigger VehicleTriggerDiscount on Vehicle__c (before insert, before update) {
    if((trigger.isbefore && trigger.isInsert) || (trigger.isbefore && trigger.isupdate)){
        for (Vehicle__c vehicle : Trigger.new) {
            if (vehicle.Discount__c < 10) {
                Decimal maxOnRoadPrice = vehicle.On_Road_Price__c * ((100-vehicle.Discount__c)/100) ;        
                vehicle.On_Road_Price__c = maxOnRoadPrice;
                vehicle.Status__c = 'Approved';
            }
            
        }
    }
}