import { LightningElement, wire } from 'lwc';

// import ssc apex method

import getAccounts from '@salesforce/apex/apex_1412_eg1_getAccount_wire.getAccounts'

// import update record

import { updateRecord } from 'lightning/uiRecordApi'

// import Apex Refresh

import {refreshApex} from '@salesforce/apex'

// import toast message

import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class Lwc_eg1_0401_csc_impe_updateRecord extends LightningElement 
{
    colmn = [
           {label:'Account Name', fieldName:'Name', type:'text', editable: true},
           {label:'Account Phone', fieldName:'Phone', type:'Phone', editable: true},
           {label:'Account Fax', fieldName:'Fax', type:'Phone'},
           {label:'Account Type', fieldName:'Type', type:'text'},
           {label:'Account Rating', fieldName:'Rating', type:'text'}

        ];

    draftValues;
    searchTXT1;
    searchTXT2;

    @wire(getAccounts, {searchtxt : '$searchTXT2'}) detail;

    capSearchMe(event)
    {
        this.searchTXT1 = event.target.value;
    }

    SearchME(event)
    {
        this.searchTXT2 = this.searchTXT1;
    }

    handleSave(event)
    {

        // get all the changed records

        const updatedFields = event.detail.draftValues;

        const promises = updatedFields.map(
                                             draft =>{
                                                        const recordInput = {fields : draft};
                                                        return updateRecord(recordInput);
                                                     }
                                           );
                            
        Promise.all(promises).then(result =>{
                                               // Reset Draft Values

                                               this.draftValues=[];

                                               // refresh the table to reflet new change data
                                               
                                               const evt = new ShowToastEvent({
                                                                                title:'Changes Made Successfully..',
                                                                                message:'woww!!! Details Got Saved Successfully',
                                                                                variant:'success',
                                                                              });
                                                                                this.dispatchEvent(evt);

                                               return refreshApex(this.detail);

                                               
            
        
                                            }).catch(error =>{
                                                // copy toast message porgemam

                                                const evt =  new ShowToastEvent({
                                                                                    title:'Saving Details Failed...',
                                                                                    message:'OOPS!!! Details ois not being saved succesfully due to '+ error,
                                                                                    variant:'error',
                                                                                });
                                                                                    this.dispatchEvent(evt);

                                            });

    }
}