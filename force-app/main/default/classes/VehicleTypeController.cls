public with sharing class VehicleTypeController {
    @AuraEnabled(cacheable=true)
    public static List<Vehicle__c> getVehiclesByType(String type) {
        return [SELECT Id, Name, Category__c FROM Vehicle__c WHERE Category__c = :type];
    }
}