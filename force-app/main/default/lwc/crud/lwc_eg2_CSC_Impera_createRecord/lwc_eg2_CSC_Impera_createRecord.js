import { LightningElement } from 'lwc';

import createLead from '@salesforce/apex/apex_eg2_CSC_Impera_createRecord.createLead'

import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class Lwc_eg2_CSC_Impera_createRecord extends LightningElement 
{
    FirstName='';
    LastName='';
    Company='';
    Phone='';
    Email='';
    Title='';
    Rating='';

    ratingOptions =[
                   {label:'Hot', value:'Hot'},
                   {label:'Warm', value:'Warm'},
                   {label:'Cold', value:'Cold'}
    ];

    capFirstName(event)
    {
        this.FirstName = event.target.value;
    }

    capLastName(event)
    {
        this.LastName = event.target.value;
    }

    capCompany(event)
    {
        this.Company = event.target.value;
    }

    capPhone(event)
    {
        this.Phone = event.target.value;
    }

    capEmail(event)
    {
        this.Email = event.target.value;
    }

    capTitle(event)
    {
        this.Title = event.target.value;
    }

    capRating(event)
    {
        this.Rating = event.detail.value;
    }

    handleCreate(event)
    {

        if (!this.LastName || !this.Company) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Error',
                message: 'Last Name and Company are required',
                variant: 'error'
            })
        );
        return;
    }

        createLead({
                      firstName: this.FirstName,
                      lastName: this.LastName,
                      company: this.Company,
                      phone: this.Phone,
                      email: this.Email,
                      title: this.Title,
                      rating: this.Rating

                   }).then((result) => {
                                       this.dispatchEvent(
                                          new ShowToastEvent({
                                                                title: 'Success',
                                                                message: 'Lead created with ID: ' + result,
                                                                variant: 'success'
                                                             })
                                                          );   
                   }).catch((error) => {
                                      this.dispatchEvent(
                                          new ShowToastEvent({
                                                                title: 'Error',
                                                                message: error.body.message,
                                                                variant: 'error'
                                                             })
                                                          ); 
                   });
    }
}