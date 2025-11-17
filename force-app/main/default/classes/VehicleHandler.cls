public class VehicleHandler {
 
    public static void handleCheckboxChange(List<Vehicle__c> newRecords) {
        List<Id> vehicleIdsToUpdate = new List<Id>();
 
        System.debug('Calling the Handler Method');
 
        // Collect vehicle IDs where Flag__c is true
        for (Vehicle__c v : newRecords) {
            if (v.Flag__c == true) {
                vehicleIdsToUpdate.add(v.Id);
            }
        }
 
        // If there are vehicles to update, invoke the future method
        if (!vehicleIdsToUpdate.isEmpty()) {
            System.debug('Calling the future Method');
            updateStatus(vehicleIdsToUpdate);
        }
    }
 
    @future
    public static void updateStatus(List<Id> vehicleIdsToUpdate) {
        System.debug('Going into Future Method');
        // Query only the required fields (Id and Status__c) for performance
        List<Vehicle__c> vehiclesToUpdateList = [SELECT Id, Status__c FROM Vehicle__c WHERE Id IN :vehicleIdsToUpdate];
        System.debug(vehiclesToUpdateList);
 
        // Update the status only if it's not already 'Approved'
        for (Vehicle__c v : vehiclesToUpdateList) {
            if (v.Status__c != 'Approved') {
                v.Status__c = 'Approved';  // Set to Approved if it's not already
                System.debug(v.Status__c);
            }
        }
 
        // Only perform the DML operation if there are records to update
        if (!vehiclesToUpdateList.isEmpty()) {
            System.debug('Before Updating');
            try {
                update vehiclesToUpdateList;
            } catch (DMLException e) {
                System.debug(e.getMessage());
            }
            System.debug('After Updating');
        }
    }
}