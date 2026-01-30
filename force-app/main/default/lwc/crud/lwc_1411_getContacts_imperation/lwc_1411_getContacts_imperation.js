import { LightningElement } from 'lwc';

import getRecords from '@salesforce/apex/apex_1411_getContacts_imperation.getRecords'

export default class Lwc_1411_getContacts_imperation extends LightningElement
{

    contacts;
    error;
    searchtxt='';
    


    // connectedCallback()
    // {
    //     this.loadContacts();
    // } 

    capConvalue(event)
    {
        this.searchtxt = event.target.value;
    }

    getRecord(event)
    {
        // this.loadContacts();
        
      getRecords({searchtxt :this.searchtxt})
            .then(result => {
                this.contacts = result;
                this.error = undefined;
            })
            .catch(error =>{
                this.error = error;
                this.contacts = undefined;
            });  
    }

    // loadContacts(event)
    // {
        
        
    //     getRecords({searchtxt :this.searchtxt})
    //         .then(result => {
    //             this.contacts = result;
    //             this.error = undefined;
    //         })
    //         .catch(error =>{
    //             this.error = error;
    //             this.contacts = undefined;
    //         }); 
    // } 
}