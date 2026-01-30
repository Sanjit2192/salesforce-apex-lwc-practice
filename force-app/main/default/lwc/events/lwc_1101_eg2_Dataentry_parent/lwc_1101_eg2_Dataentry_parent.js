import { LightningElement } from 'lwc';

export default class Lwc_1101_eg2_Dataentry_parent extends LightningElement 
{
    firstName;
    lastName;
    phone;
    email;

    firstName_c;
    lastName_c;
    phone_c;
    email_c;

    capFirstNam(event)
    {
        this.firstName = event.target.value;
    }

    capFLastNam(event)
    {
        this.lastName = event.target.value;
    }

    capPhoneNam(event)
    {
        this.phone = event.target.value;
    }

    capEmailNam(event)
    {
        this.email = event.target.value;
    }


    handleSubmit(event)
    {
        this.firstName_c = this.firstName;
        

    }
}