import { LightningElement, api , wire} from 'lwc';

import getContactRecord from '@salesforce/apex/apex_1511_eg1_getContactRecord.getContactRecord'

import {updateRecord} from 'lightning/uiRecordApi'

import {refreshApex } from '@salesforce/apex'

import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class Lwc_1501_eg1_updateContactRecord extends LightningElement 
{
    column = [
               {label:"FirstName", fieldName:'FirstName', type:'string', editable:true},
               {label:"LastName", fieldName:'LastName', type:'string', editable:true},
               {label:"Phone", fieldName:'Phone', type:'Phone', editable:true},
               {label:"Email", fieldName:'Email', type:'email', editable:true},
               {label:"Department", fieldName:'Department', type:'string', editable:true},
               {label:"Title", fieldName:'Title', type:'string', editable:true},
               {label:"MailingCountry", fieldName:'MailingCountry', type:'string', editable:true},
               {label:"MailingCity", fieldName:'MailingCity', type:'string', editable:true}
             ];


    searchText1;
    searchText2;

    draftValues=[];


    capSearchName(event)
    {
        this.searchText1 = event.target.value;
    }

    handleSearch(event)
    {
        this.searchText2 = this.searchText1;
    }


    @wire(getContactRecord, {text : '$searchText2'}) contact;



    handleTable(event)
    {
        const updatedValues = event.detail.draftValues;


        const promises = updatedValues.map(draft => {
                                                        const recordInput = { fields : draft};
                                                        return updateRecord(recordInput);
                                                     });


        Promise.all(promises).then(result => {
                                                 this.draftValues =[];

                                                 this.dispatchEvent(new ShowToastEvent({
                                                                                         title:'Changes Made Successfully.',
                                                                                         message:'The Records you trying to update is successfuly updated..',
                                                                                         variant:'success',
                                                                                       })
                                                                   );
                                                         
                                                 return refreshApex(this.contact); 
                                           })

                             .catch(error => {
                                                 this.dispatchEvent( new ShowToastEvent({
                                                                                          title:'Error',
                                                                                          message:'Details Not Updated Successfully due to ' + error.body.message,
                                                                                          variant:'error',
                                                                                      })
                                                                   );
                                              });
    }
}