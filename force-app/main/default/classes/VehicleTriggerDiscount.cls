@isTest
public class VehicleTriggerDiscount {
    @isTest
    static void testVehicleTriggerDiscount() {
        // Create a test vehicle with a discount less than 10
        Vehicle__c testVehicle = new Vehicle__c();
        testVehicle.Discount__c = 5;
        testVehicle.On_Road_Price__c = 100000;
        
        // Insert the test vehicle to trigger the before insert logic
        insert testVehicle;
        
        // Retrieve the inserted vehicle
        testVehicle = [SELECT On_Road_Price__c FROM Vehicle__c WHERE Id = :testVehicle.Id];
        
        // Verify the on-road price is updated correctly
        Decimal expectedPrice = 100000 * ((100 - 5) / 100);
        System.assertEquals(expectedPrice, testVehicle.On_Road_Price__c);
        
        // Update the vehicle with a different discount
        testVehicle.Discount__c = 8;
        update testVehicle;
        
        // Retrieve the updated vehicle
        testVehicle = [SELECT On_Road_Price__c FROM Vehicle__c WHERE Id = :testVehicle.Id];
        
        // Verify the on-road price is updated correctly
        expectedPrice = 100000 * ((100 - 8) / 100);
        System.assertEquals(expectedPrice, testVehicle.On_Road_Price__c);
    }
}