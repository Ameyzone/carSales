public with sharing class CarSalesController {
    @AuraEnabled(cacheable=true)
    public static List<AggregateResult> getTopSoldCars() {
        return [SELECT Vehicle__r.Name, COUNT(Id) carCount
                FROM Vehicle_Sales__c
                GROUP BY Vehicle__r.Name
                ORDER BY COUNT(Id) DESC
                LIMIT 3];
    }
}