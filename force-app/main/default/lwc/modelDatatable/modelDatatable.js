import { LightningElement, wire, track } from 'lwc';
import getModel from '@salesforce/apex/modelClass.getModel';

export default class ModelDatatable extends LightningElement {
    @track modelRecord = [];

    columns = [
        {
            label: 'Model Name',
            fieldName: 'recordUrl', // Use a custom field for the URL
            type: 'url', // Change type to url
            typeAttributes: {
                label: { fieldName: 'Name' }, // Display the Name field
                target: '_self' // Open in the same tab
            },
            sortable: false,
            cellAttributes: { alignment: 'left' }
        },
        {
            label: 'Model Year',
            fieldName: 'Model_Year__c',
            type: 'text',
            sortable: false,
            cellAttributes: { alignment: 'left' }
        }
    ];

    @wire(getModel)
    wiredModels({ error, data }) {
        if (data) {
            this.modelRecord = data.map((model) => {
                return {
                    ...model,
                    recordUrl: `/detail/${model.Id}` // Construct the full URL
                };
            });
            console.log(this.modelRecord);
        } else if (error) {
            console.error('Error fetching model data:', error);
            this.modelRecord = [];
        }
    }

    get hasData() {
        return this.modelRecord.length > 0;
    }
}