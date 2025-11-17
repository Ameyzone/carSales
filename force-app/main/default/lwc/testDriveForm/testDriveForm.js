import { LightningElement, track } from 'lwc';
import createTestDriveAndContact from '@salesforce/apex/TestDriveController.createTestDriveAndContact';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class TestDriveForm extends LightningElement {
  @track customerName = '';
  @track email = '';
  @track model = '';
  @track dateAndTime = '';

  handleInputChange(event) {
    const field = event.target.dataset.id;
    this[field] = event.target.value;
  }

  handleSubmit() {
    const testDrive = {
      Customer_Name__c: this.customerName,
      Email__c: this.email,
      Model__c: this.model,
      Date_And_Time__c: this.dateAndTime
    };

    createTestDriveAndContact({ 
      testDrive: testDrive, 
      lastName: this.customerName, 
      email: this.email, 
      accountId: '001WU00000P8EQnYAN' // Ensure this is a valid Account ID
    })
    .then(() => {
      this.dispatchEvent(
        new ShowToastEvent({
          title: 'Success',
          message: 'Test Drive and Contact created successfully',
          variant: 'success'
        })
      );
      // Reset form fields
      this.customerName = '';
      this.email = '';
      this.model = '';
      this.dateAndTime = '';
    })
    .catch(error => {
      console.error('Error creating records:', error);
      this.dispatchEvent(
        new ShowToastEvent({
          title: 'Error creating records',
          message: error.body.message,
          variant: 'error'
        })
      );
    });
  }
}