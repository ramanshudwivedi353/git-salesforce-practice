import { LightningElement } from 'lwc';
import createContactRec from '@salesforce/apex/CreateContactApexClass.createContactRec';
import createContactRecord from '@salesforce/apex/CreateContactApexClass.createContactRecord';
export default class Createcontactcomponent extends LightningElement {
    firstName;
    lastName;
    email;
    phone;
    isLoading = false;
    contactRecord = {
        FirstName: '',
        LastName: '',
        Email: '',
        Phone: ''
    };

    /*handleInputChnage(event){
        let fieldName = event.target.name;
        console.log('Field==>'+field);
        if(field === 'First Name'){
            this.firstName = event.target.value;
        }else if(field === 'Last Name'){
            this.lastName = event.target.value;
        }else if(field === 'Email'){
            this.email = event.target.value;
        }else if(field === 'Phone'){
            this.phone = event.target.value;
        }
    }*/

    /*handleCreateContact(event){
        this.isLoading = true;
        createContactRec({firstName:this.firstName, lastName:this.lastName, email:this.email, phone:this.phone})
        .then(result =>{
            console.log('Contact Created Successfully==>'+result);
        })
        .catch(error =>{
            console.error('Error in creating contact==>'+error);
        })
        .finally(()=>{
            this.isLoading = false;
        });
    }*/

    handleInputChnage(event){
        let fieldName = event.target.name;
        let value = event.target.value;
        this.contactRecord[fieldName] = value;
    } 
        
    handleCreateContact(event){
        this.isLoading = true;
        createContactRecord({contactWrapper:this.contactRecord})
        .then(result =>{
            console.log('Contact Created Successfully==>'+result);
        })
        .catch(error =>{
            console.error('Error in creating contact==>'+error);
        })
        .finally(()=>{
            this.isLoading = false;
        });
    }

}