import { LightningElement } from 'lwc';

export default class Parentcomponent extends LightningElement {
    parentMessage = 'Hello from Parent Component';
    childmsg = 'Hello from Parent to Child';
    contactDetails = ''; 
    handleParentClick(event) {
        const childComponent = this.template.querySelector('c-childcomponent');
        childComponent.handelClick();
    }
    handleChildEvent(event) {
        this.contactDetails = event.detail.contact;
        alert('Received event from child component with contact details: ' + JSON.stringify(this.contactDetails));
    }
}