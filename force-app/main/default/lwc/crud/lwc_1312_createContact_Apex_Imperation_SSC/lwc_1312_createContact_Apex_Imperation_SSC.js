import { LightningElement } from 'lwc';

import createContact from '@salesforce/apex/apex_1312_createContact_SSC_Imperation.createContact';

export default class Lwc_1312_createContact_Apex_Imperation_SSC extends LightningElement
 {
    Msgggg;
    FirName;
    LasName;
    ConEmail;
    ConPhone;

    capFName(event)
    {
        this.FirName = event.target.value;
    }
    capLName(event)
    {
        this.LasName = event.target.value;
    }
    capEmail(event)
    {
        this.ConEmail = event.target.value;
    }
    capPhone(event)
    {
        this.ConPhone = event.target.value;
    }

    saveMe(event)
    {
        createContact({'Fname' :this.FirName, 'LName':this.LasName, 'Email': this.ConEmail, 'Phone':this.ConPhone}).then(result => {
                                                                                                                 this.Msgggg = result;
                                                                                                                }).catch(error => {
                                                                                                                    
                                                                                                                })


    }

 }