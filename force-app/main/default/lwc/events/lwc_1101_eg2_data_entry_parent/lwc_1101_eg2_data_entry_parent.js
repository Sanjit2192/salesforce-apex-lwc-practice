import { LightningElement } from 'lwc';

export default class Lwc_1101_eg2_data_entry_parent extends LightningElement 
{
    firstName;
    lastName;
    phone;
    email;

    firstName_c;
    lastName_c;
    phone_c;
    email_c;

    capFName(event)
    {
        this.firstName = event.target.value;
    }

    capLName(event)
    {
        this.lastName = event.target.value;
    }

    capPhone(event)
    {
        this.phone = event.target.value;
    }

    capEmail(event)
    {
        this.email = event.target.value;
    }

    handleSubmit(event)
    {
        this.firstName_c = this.firstName;
        this.lastName_c = this.lastName;
        this.phone_c = this.phone;
        this.email_c = this.email;
    }
}