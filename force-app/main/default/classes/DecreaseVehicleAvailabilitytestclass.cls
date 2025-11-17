@isTest
public class DecreaseVehicleAvailabilitytestclass {
    
@testsetup
    public static void decreaseVehicleData()
    {
      Vehicle__c vehRec = new Vehicle__c(Vehicle_Availability__c = 2);
      insert vehRec;
        
      Vehicle_Sales__c vehSaleRec = new Vehicle_Sales__c(Vehicle__c = vehRec.Id);
      insert vehSaleRec;
        
        
    }
    
    @isTest
    static void testdata()
    {
       list <Vehicle_Sales__c> VehList = [select id,Vehicle__c from Vehicle_Sales__c ];
		Test.startTest();
        //VehicleSalesTriggerHandler.decreaseVehicleAvailability(VehList);
        Test.stopTest();
        
        Vehicle__c updateVeh = [select id , Vehicle_Availability__c from Vehicle__c];
        
        system.assertEquals(1,updateVeh.Vehicle_Availability__c,'huii');
        
       
    }

}