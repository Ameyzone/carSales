import { LightningElement } from 'lwc';
import finalCar from '@salesforce/resourceUrl/NewCar2';
import finalCar2 from '@salesforce/resourceUrl/NewCar3';
export default class CarGrid3 extends LightningElement {
    car1Url = `${finalCar}/NewCars2/car1.png`;
    car2Url = `${finalCar}/NewCars2/car2.png`;
    car3Url = `${finalCar}/NewCars2/car4.png`;
    car4Url = `${finalCar2}/NewCars3/car10.png`;
    car5Url = `${finalCar}/NewCars2/car7.png`;
    car6Url = `${finalCar2}/NewCars3/car6.png`;

    showDetails(event) {
        const details = event.currentTarget.querySelector('.car-details');
        details.style.display = 'flex';
    }

    hideDetails(event) {
        const details = event.currentTarget.querySelector('.car-details');
        details.style.display = 'none';
    }
}