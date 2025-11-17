public class VehicleSalesTriggerHandler {
    public static void decreaseVehicleAvailability(List<Vehicle_Sales__c> sales) {
        // Collect the IDs of the related Vehicle records
        Set<Id> vehicleIds = new Set<Id>();
        for (Vehicle_Sales__c sale : sales) {
            if (sale.Vehicle__c != null) {
                vehicleIds.add(sale.Vehicle__c);
            }
        }

        // Query the related Vehicle records
        List<Vehicle__c> vehicles = [SELECT Id, Vehicle_Availability__c FROM Vehicle__c WHERE Id IN :vehicleIds];

        // Decrease the available number of vehicles
        for (Vehicle__c vehicle : vehicles) {
            vehicle.Vehicle_Availability__c -= 1;
        }

        // Perform the update
        update vehicles;
    }
}