import { LightningElement } from 'lwc';

export default class BasicLWC extends LightningElement {
    handleClick() {
       
        this.template.querySelectorAll('lightning-input').forEach(input => {
            alert(input.name + ': ' + input.value);
        });
    }
}