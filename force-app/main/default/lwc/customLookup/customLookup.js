import { LightningElement, api, track, wire } from 'lwc';
import searchRecords from '@salesforce/apex/LookupController.searchRecords';

export default class CustomLookup extends LightningElement {
    @api label;
    @api objectApiName;
    @api fieldApiName;
    @track searchKey = '';
    @track searchResults;
    
    handleSearchKeyChange(event) {
        this.searchKey = event.target.value;
        this.search();
    }

    search() {
        searchRecords({ searchKey: this.searchKey, objectApiName: this.objectApiName, fieldApiName: this.fieldApiName })
            .then(result => {
                this.searchResults = result;
            })
            .catch(error => {
                console.error('Error:', error);
            });
    }

    handleSelect(event) {
        const recordId = event.target.dataset.id;
        const selectEvent = new CustomEvent('select', { detail: recordId });
        this.dispatchEvent(selectEvent);
    }
}