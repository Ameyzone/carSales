public with sharing class VehicleController {
    @AuraEnabled(cacheable=true)
    public static List<Vehicle__c> getCars() {
        return [SELECT Id, Name, On_Road_Price__c, Fuel_Type__c  FROM Vehicle__c WHERE Fuel_Type__c != null limit 3];
    }
}