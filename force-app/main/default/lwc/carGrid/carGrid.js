import { LightningElement, track } from 'lwc';
import CarFolder from '@salesforce/resourceUrl/CarFolder';

export default class CarGrid extends LightningElement {
    @track cars = [
        {
            id: '1',
            name: 'Tesla Model S',
            category: 'Trending',
            price: '$89,990',
            imageUrl: `${CarFolder}/car1.jpeg`
        },
        {
            id: '2',
            name: 'Ford Mustang Mach-E',
            category: 'Popular',
            price: '$42,895',
            imageUrl: `${CarFolder}/car2.jpeg`
        },
        {
            id: '3',
            name: 'Lucid Air',
            category: 'Upcoming',
            price: '$77,400',
            imageUrl: `${CarFolder}/car3.jpeg`
        }
    ];
}