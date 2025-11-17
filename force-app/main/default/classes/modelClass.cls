public without sharing class modelClass {
    @AuraEnabled(cacheable=true)
    public static List<Model__c> getModel() {
            return [SELECT Id, Name, Model_Year__c FROM Model__c];
       
    }
}