import { LightningElement } from 'lwc';
import carImages from '@salesforce/resourceUrl/carImages';

export default class CarImage extends LightningElement {
    currentImage = `${carImages}/myImage.png`;
    imageIndex = 0;

    images = [
        `${carImages}/carImages/image1.jpg`,
        `${carImages}/carImages/image2.jpg`,
        `${carImages}/carImages/image3.jpg`,
        // `${carImages}/carImages/image4.png`,
    ];

    imageRotate;

    connectedCallback() {
        this.startImage();
    }

    startImage() {
        this.imageRotate = setInterval(() => {
            this.imageIndex = (this.imageIndex + 1) % this.images.length;
            this.updateImage();
        }, 3000); // Change the image every 3 seconds
    }

    updateImage() {
        const imageElement = this.template.querySelector('img');
        if (imageElement) {
            imageElement.style.opacity = '0'; // Fade out current image
            setTimeout(() => {
                this.currentImage = this.images[this.imageIndex];
                imageElement.style.opacity = '1'; // Fade in new image
                console.log('Image changed to:', this.currentImage);
            }, 500); // Wait for fade out to complete
        } else {
            console.error('Image element not found');
        }
    }

    disconnectedCallback() {
        if (this.imageRotate) {
            clearInterval(this.imageRotate);
        }
    }
}