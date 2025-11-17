import { LightningElement, track, wire } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';
import { loadStyle } from 'lightning/platformResourceLoader';
import customStyles from './enhancedFinanceCalculator.css';
import ON_ROAD_PRICE_FIELD from '@salesforce/schema/Vehicle__c.On_Road_Price__c';

export default class EnhancedFinanceCalculator extends LightningElement {
    @track loanAmount = 0;
    @track interestRate = 0;
    @track loanTerm = 0;
    @track monthlyPayment = null;
    @track totalAmountPaid = null;
    @track totalInterestPaid = null;
    @track vehicleId = null;
    @track vehiclePrice = null;

    connectedCallback() {
        loadStyle(this, customStyles)
            .then(() => {
                console.log('Styles loaded successfully');
            })
            .catch(error => {
                console.error('Error loading styles', error);
            });
    }

    handleVehicleSelect(event) {
        this.vehicleId = event.detail;
    }

    @wire(getRecord, { recordId: '$vehicleId', fields: [ON_ROAD_PRICE_FIELD] })
    vehicle({ error, data }) {
        if (data) {
            this.vehiclePrice = data.fields.On_Road_Price__c.value;
            this.loanAmount = this.vehiclePrice;
        } else if (error) {
            console.error('Error fetching vehicle data', error);
        }
    }

    handleInputChange(event) {
        const field = event.target.dataset.id;
        this[field] = event.target.value;
    }

    calculatePayment() {
        const principal = parseFloat(this.loanAmount);
        const calculatedInterest = parseFloat(this.interestRate) / 100 / 12;
        const calculatedPayments = parseFloat(this.loanTerm) * 12;

        // Calculate monthly payment
        const x = Math.pow(1 + calculatedInterest, calculatedPayments);
        const monthly = (principal * x * calculatedInterest) / (x - 1);

        this.monthlyPayment = monthly.toFixed(2);
        this.totalAmountPaid = (monthly * calculatedPayments).toFixed(2);
        this.totalInterestPaid = (monthly * calculatedPayments - principal).toFixed(2);
    }
}