import { LightningElement , api } from 'lwc';

export default class Childcomponent extends LightningElement {
    childMessage = 'Hello from Child Component';

    @api message = '';

    @api handelClick() {
        alert('I am from the child component');
    }

    handleChildClick(event) {
        alert('Button in child component is clicked');
        const childcstevent = new CustomEvent('childevnt',{
            detail : { contact : { Name : 'John Doe', Email : 'test@test.com' } },
            bubbles : true
        });
        this.dispatchEvent(childcstevent);
        console.log('OUTPUTchildcstevent=====> : ', childcstevent);
    }
}