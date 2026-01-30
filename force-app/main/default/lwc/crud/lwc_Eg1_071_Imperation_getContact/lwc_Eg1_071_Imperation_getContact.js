import { LightningElement } from 'lwc';


import getContact from '@salesforce/apex/Apex_Eg1_071_Imperation_getContact.getContact'

import { updateRecord } from 'lightning/uiRecordApi';

import { refreshApex } from '@salesforce/apex'


import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class Lwc_Eg1_071_Imperation_getContact extends LightningElement 
{
    column =[
        {label:'FirstName', fieldName:'FirstName', type:'String', editable:true},
        {label:'LastName', fieldName:'LastName', type:'String', editable:true},
        {label:'Phone', fieldName:'Phone', type:'phone', editable:true},
        {label:'Email', fieldName:'Email', type:'email', editable:true},
        {label:'Fax', fieldName:'Fax', type:'String', editable:true}
      ];

      contacts=[];

      error;

      serachtext1='';
      draftValues;
    

      captureSearch(event)
      {
        this.serachtext1 = event.target.value;
      }

      handleSearch(event)
      {
        getContact({searchTXT:this.serachtext1})
               .then(result => {
                       this.contacts = result;
                       this.error = undefined;
               }).catch(error => {
                       this.error = error;
                       this.contacts= undefined;
               });  
      }

      saveUpdate(event)
      {
        const updatedValues = event.detail.draftValues;

        const promises = updatedValues.map(
                                            draft => {
                                                        // const recordInput = {fields : {
                                                        //                                  ...draft
                                                        //                               }
                                                        //                      };

                                                        const recordInput = {fields : draft};                     

                                                        return updateRecord(recordInput);
                                                     }
                                           );

                                           Promise.all(promises).then(result => {
                                                                                  this.draftValues =[];

                                                                                   this.handleSearch();

                                           }).catch(error =>{});
      }

      
}