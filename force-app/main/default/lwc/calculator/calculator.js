import { LightningElement, track } from 'lwc';

export default class PaymentCalculator extends LightningElement {
    @track carPrice = 0;
    @track downPayment = 0;
    @track interestRate = 0;
    @track loanTerm = 0;
    @track monthlyPayment = 0;

    handleInputChange(event) {
        const field = event.target.dataset.id;
        if (field === 'carPrice') {
            this.carPrice = parseFloat(event.target.value);
        } else if (field === 'downPayment') {
            this.downPayment = parseFloat(event.target.value);
        } else if (field === 'interestRate') {
            this.interestRate = parseFloat(event.target.value);
        } else if (field === 'loanTerm') {
            this.loanTerm = parseInt(event.target.value, 10);
        }
    }

    calculatePayment() {
        const principal = this.carPrice - this.downPayment;
        const monthlyInterestRate = this.interestRate / 100 / 12;
        const numberOfPayments = this.loanTerm;

        if (this.carPrice && this.loanTerm) {
            this.monthlyPayment = (principal * monthlyInterestRate) / (1 - Math.pow(1 + monthlyInterestRate, -numberOfPayments));
            this.monthlyPayment = this.monthlyPayment.toFixed(2); // Format to 2 decimal places
        } else {
            this.monthlyPayment = 0;
        }
    }
}