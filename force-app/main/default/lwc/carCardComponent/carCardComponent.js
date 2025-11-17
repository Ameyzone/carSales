import { LightningElement, track, wire } from 'lwc';
import getCars from '@salesforce/apex/VehicleController.getCars';

export default class CarCards extends LightningElement {
    @track cars;
    @track isModalOpen = false;
    @track selectedCar;

    @wire(getCars)
    wiredCars({ error, data }) {
        if (data) {
            this.cars = data;
        } else if (error) {
            console.error(error);
        }
    }

    handleCardClick(event) {
        const carId = event.currentTarget.dataset.id;
        this.selectedCar = this.cars.find(car => car.Id === carId);
        this.isModalOpen = true;
    }

    closeModal() {
        this.isModalOpen = false;
    }
}