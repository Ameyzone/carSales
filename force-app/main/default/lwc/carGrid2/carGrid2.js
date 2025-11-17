import { LightningElement, track } from 'lwc';
import finalCar from '@salesforce/resourceUrl/finalCar';

export default class CarGrid extends LightningElement {
    @track cars = [
        {
            id: '1',
            name: 'Tesla Model S',
            category: 'Trending',
            price: '$89,990',
            imageUrl: `${finalCar}/finalCar/car1.png`
        },
        {
            id: '2',
            name: 'Ford Mustang Mach-E',
            category: 'Popular',
            price: '$42,895',
            imageUrl: `${finalCar}/finalCar/car2.png`
        },
        {
            id: '3',
            name: 'Lucid Air',
            category: 'Upcoming',
            price: '$77,400',
            imageUrl: `${finalCar}/finalCar/car3.png`
        }
    ];
}