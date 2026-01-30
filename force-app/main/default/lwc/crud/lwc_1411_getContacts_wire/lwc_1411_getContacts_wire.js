import { LightningElement, wire } from 'lwc';

import getContacts from '@salesforce/apex/apex_1411_getContacts_wire.getContacts'

export default class Lwc_1411_getContacts_wire extends LightningElement 
{

    searchTXT;
    searchTXT2;

    capSearchText(event)
    {
        this.searchTXT = event.target.value;
    }

    getRecord(event)
    {
        this.searchTXT2 = this.searchTXT;   // searchTXT2 is used to trigger the Apex call.It stores the final value that should be sent to Apex.
        // If we directly used searchTXT in @wire: Apex would run every time the input changes.That is bad for performance

    }


    @wire(getContacts, {searchTXT :'$searchTXT2'}) con;
}