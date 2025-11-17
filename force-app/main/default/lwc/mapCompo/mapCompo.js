import { LightningElement, track } from 'lwc';

export default class MapCompo extends LightningElement {
    @track mapMarkers = [
        
            {
                location: {
                    Street: '123 MG Road',
                    City: 'Bangalore',
                    State: 'Karnataka',
                    PostalCode: '560001',
                    Country: 'India'
                },
                title: 'MG Road Dealership',
                description: 'Your trusted dealership in the heart of Bangalore.',
            },
            {
                location: {
                    Street: '456 Indiranagar',
                    City: 'Bangalore',
                    State: 'Karnataka',
                    PostalCode: '560038',
                    Country: 'India'
                },
                title: 'Indiranagar Dealership',
                description: 'Visit us in Indiranagar for the best deals!'
            }
            
        
    ];

    @track selectedLocation;

    handleMarkerSelect(event) {
        this.selectedLocation = event.detail.selectedMarkerValue;
    }

    // getDirections() {
    //     const baseUrl = 'https://www.google.com/maps/dir/?api=1';
    //     const selectedMarker = this.mapMarkers.find(marker => marker.title === this.selectedLocation);
    //     if (selectedMarker) {
    //         const { Street, City, State, PostalCode } = selectedMarker.location;
    //         const destination = `${Street}, ${City}, ${State}, ${PostalCode}`;
    //         window.open(`${baseUrl}&destination=${encodeURIComponent(destination)}`, '_blank');
    //     }
    // }
}