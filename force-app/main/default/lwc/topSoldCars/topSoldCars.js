import { LightningElement, api, wire } from 'lwc';
import getTopSoldCars from '@salesforce/apex/CarSalesController.getTopSoldCars';

export default class TopSoldCars extends LightningElement {
    @api cars;
    showCars = false;

    @wire(getTopSoldCars)
    wiredCars({ error, data }) {
        if (data) {
            this.cars = data;
        } else if (error) {
            console.error('Error fetching top sold cars:', error);
        }
    }

    get topCar1() {
        return this.cars ? this.cars[0] : {};
    }

    get topCar2() {
        return this.cars ? this.cars[1] : {};
    }

    get topCar3() {
        return this.cars ? this.cars[2] : {};
    }

    handleButtonClick() {
        this.showCars = !this.showCars;
    }
}