import { LightningElement, wire, track } from 'lwc';
import getVehiclesByStatus from '@salesforce/apex/VehicleStatusController.getVehiclesByStatus';

const COLUMNS = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Sale Status', fieldName: 'Sale_Status__c' }
];

export default class VehicleList extends LightningElement {
    @track selectedStatus = 'None';
    columns = COLUMNS;

    get statusOptions() {
        return [
            { label: 'None', value: 'None' },
            { label: 'Available', value: 'Available' },
            { label: 'Resale', value: 'Resale' }
        ];
    }

    @wire(getVehiclesByStatus, { status: '$selectedStatus' })
    vehicles;

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
    }

    get showDataTable() {
        return this.selectedStatus !== 'None' && this.vehicles.data && this.vehicles.data.length > 0;
    }
}