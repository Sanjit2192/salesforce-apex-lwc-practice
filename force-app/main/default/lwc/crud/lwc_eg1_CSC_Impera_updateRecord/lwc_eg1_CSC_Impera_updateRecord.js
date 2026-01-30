import { LightningElement , wire} from 'lwc';

// import apex method called by wire

import getContacts from '@salesforce/apex/apex_eg1_CSC_Impera_updateRecord.getContacts'

// import update record method

import { updateRecord } from 'lightning/uiRecordApi';

// import toast messages funtion

import { ShowToastEvent } from 'lightning/platformShowToastEvent';

// import refresh apex method to refresh page

import {refreshApex} from '@salesforce/apex'



export default class Lwc_eg1_CSC_Impera_updateRecord extends LightningElement 
{
     colm = [
                {label:'First Name' ,fieldName:'FirstName', type:'text', editable:'true'},
                {label:'Last Name' , fieldName:'LastName',  type:'string', editable:'true'},
                {label:'Fax' ,       fieldName:'Fax',       type:'phone', editable:'true'},
                {label:'Phone' ,     fieldName:'Phone',     type:'phone', editable:'true'},
                {label:'Mailing City',fieldName:'MailingCity',type:'string', editable:'true'},
                {label:'Mailing Country'  ,fieldName:'MailingCountry', type:'string', editable:'true'}
            ];


     

            searchTxt1;
            searchTxt2;

            data;
            error;

            draftValues=[];

            wiredResults;


            capSearch(event)
            {
                this.searchTxt1 = event.target.value;
            }

            handleSearch(event)
            {
                this.searchTxt2 = this.searchTxt1;
            }

           // @wire(getContacts, {searchTXT : '$searchTxt2'}) detail;

           @wire(getContacts,{searchTXT : '$searchTxt2'}) 
               wiredData(result)
               {
                this.wiredResults = result;      // 2. Store the whole result for refreshApex

                const {data,error} = result;

                if(data)
                {
                   this.data = data;
                   this.error   = undefined;
                }
                else
                 {
                    this.error = error;
                    this.data = undefined;
                 }                  
               }

            handleSave(event)
            {
                const updatedfields = event.target.draftValues;

                const promises = updatedfields.map(
                                 draft => {
                                    const recordInput = {fields : draft};

                                    return updateRecord(recordInput);
                                 }
                );

                Promise.all(promises).then(result => {
                                           this.draftValues=[];


                                           const evt = new  ShowToastEvent({
                                                      title: 'Changes Made Successfully',
                                                      message:'WOW!!!! Details got updated succesfully ',
                                                      variant:'success',
                                           });

                                           this.dispatchEvent(evt);

                                           // refresh the table to reflect new change

                                           return refreshApex(this.wiredResults);

                                   }).catch(error => {
                                            
                                            const evt = new ShowToastEvent({
                                                  title :'Saving Details Failed...',
                                                  message:'Details were not being saved succesfully due to '+ error,
                                                  variant:'error',
                                            });

                                            this.dispatchEvent(evt);
                                   });
            }    

}