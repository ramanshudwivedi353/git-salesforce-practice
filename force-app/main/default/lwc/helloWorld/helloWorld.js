import { LightningElement, api, track, wire } from 'lwc';
import sayHello from '@salesforce/apex/HelloWorld.sayHello';
import getContacts from '@salesforce/apex/HelloWorld.getContacts';
import getOppties from '@salesforce/apex/HelloWorld.getOppties';

export default class HelloWorld extends LightningElement {
  message = 'Welcome to Salesforce LWC Practice 2026!';
  @api recordId = ''; // public porperty
  @api accountId = '001g5000009gV78AAE';
  contactsList = [];
  opptiesList = [];
  error = '';
  isloading = false;

  @wire(getContacts, { accId: '$accountId' })
  wiredContacts(result) {

    const { error, data } = result;

    if (data) {

      console.log('contacts:=====>1 ', data);

      // Deep clone wired data
      this.contactsList = JSON.parse(JSON.stringify(data));

      console.log('contactsList:=====>1- ', JSON.stringify(this.contactsList));

      // Update Email field
      this.contactsList.forEach(function (contact) {
        console.log('Contact=====> ', contact);
        contact.Email = 'test@test.com';
      });

      console.log('Contacts List:=====>2-- ', JSON.stringify(this.contactsList));

    }
    else if (error) {

      this.error = error;
      console.error('Error fetching contacts: ', error);

    }
  }
  constructor() {
    super();
    console.log('Constructor called. Account ID: ', this.accountId);
    getOppties();
  }

  handelGetOppties() {
    this.isloading = true;
    getOppties({ accId: this.accountId })
      .then((result) => {

        this.opptiesList = result;
        console.log('result: ', JSON.stringify(result));
        console.log('Opportunities: ', this.opptiesList);

      })
      .catch((error) => {
        this.error = error;
        console.error('Error fetching opportunities: ', error);
      })
      .finally(() => {
        this.isloading = false;
        console.log('Finished fetching opportunities.');

      })

  }











  // way of wring the method to call the Apex method using @wire decorator
  @wire(sayHello)
  wiredSayHello({ error, data }) {
    if (data) {
      this.message = data;
      console.log('OUTPUT : ', data);
    }
    if (error) {
      console.error('Error in calling Apex method:', error);
    }
  }
  // way of writing the method as wireing a property to call the Apex method using @wire decorator
  @wire(sayHello)
  wireMessageProperty; // message : {data:Object , error:Object}


}