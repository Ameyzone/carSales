import { LightningElement, wire, track } from 'lwc';
import getVehiclesByType from '@salesforce/apex/VehicleTypeController.getVehiclesByType';

const COLUMNS = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Category', fieldName: 'Category__c' }
];

export default class VehicleTypeList extends LightningElement {
    @track selectedType = 'None';
    @track vehicles = [];
    columns = COLUMNS;

    get typeOptions() {
        return [
            { label: 'None', value: 'None' },
            { label: 'Electric', value: 'Electric' },
            { label: 'Non-Electric', value: 'Non-Electric' }
        ];
    }

    @wire(getVehiclesByType, { type: '$selectedType' })
    wiredVehicles({ error, data }) {
        if (data) {
            this.vehicles = data;
        } else if (error) {
            this.vehicles = [];
            console.error(error);
        }
    }

    handleTypeChange(event) {
        this.selectedType = event.detail.value;
    }

    get showDataTable() {
        return this.selectedType !== 'None' && this.vehicles.length > 0;
    }
}