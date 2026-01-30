import { LightningElement, api } from 'lwc';


import firstName from '@salesforce/schema/Contact.FirstName';
import lastName from '@salesforce/schema/Contact.LastName';
import Phone from '@salesforce/schema/Contact.Phone';
import Fax from '@salesforce/schema/Contact.Fax';
import Email from '@salesforce/schema/Contact.Email';
import Description from '@salesforce/schema/Contact.Description';


export default class Lwc_2012_Eg2_LDS_CSC_Form extends LightningElement 
{
    @api recordId;
    
    myFields = [firstName, lastName, Phone, Fax, Email, Description];

}

// api stand for - public access modifier- to declare a variable a public or method a public - public means outsider can access the variable or method- api is decorator
// api is a keyword that decalres method or variable public.