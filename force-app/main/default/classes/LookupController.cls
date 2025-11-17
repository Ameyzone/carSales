public with sharing class LookupController {
    @AuraEnabled(cacheable=true)
    public static List<sObject> searchRecords(String searchKey, String objectApiName, String fieldApiName) {
        String query = 'SELECT Id, Name FROM ' + objectApiName + ' WHERE ' + fieldApiName + ' LIKE \'%' + searchKey + '%\' LIMIT 10';
        return Database.query(query);
    }
}