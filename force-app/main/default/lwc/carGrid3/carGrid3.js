import { LightningElement } from 'lwc';
import finalCar from '@salesforce/resourceUrl/NewCar3';

export default class CarGrid3 extends LightningElement {
    car1Url = `${finalCar}/NewCars3/car1.png`;
    car2Url = `${finalCar}/NewCars3/car2.png`;
    car3Url = `${finalCar}/NewCars3/car3.png`;
    car4Url = `${finalCar}/NewCars3/car7.png`;
    car5Url = `${finalCar}/NewCars3/car8.png`;
    car6Url = `${finalCar}/NewCars3/car9.png`;

    showDetails(event) {
        const details = event.currentTarget.querySelector('.car-details');
        details.style.display = 'flex';
    }

    hideDetails(event) {
        const details = event.currentTarget.querySelector('.car-details');
        details.style.display = 'none';
    }
}