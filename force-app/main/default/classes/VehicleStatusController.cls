public with sharing class VehicleStatusController {
    @AuraEnabled(cacheable=true)
    public static List<Vehicle__c> getVehiclesByStatus(String status) {
        if (status == 'Available') {
            return [SELECT Id, Name, Sale_Status__c FROM Vehicle__c WHERE Sale_Status__c = 'Available'];
        } else if (status == 'Resale') {
            return [SELECT Id, Name, Sale_Status__c FROM Vehicle__c WHERE Sale_Status__c = 'Resale'];
        } else {
            return [SELECT Id, Name, Sale_Status__c FROM Vehicle__c];
        }
    }
}