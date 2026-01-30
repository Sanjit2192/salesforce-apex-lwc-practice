import { LightningElement } from 'lwc';

import { createRecord } from 'lightning/uiRecordApi';

// import all the fields participiting in the transaction

import ACC_NAM from '@salesforce/schema/Account.Name';
import ACC_PHN from '@salesforce/schema/Account.Phone';
import ACC_FAX from '@salesforce/schema/Account.Fax';
import ACC_IND from '@salesforce/schema/Account.Industry';
import ACC_RAT from '@salesforce/schema/Account.Rating';
import ACC_TYP from '@salesforce/schema/Account.Type';
import ACC_DES from '@salesforce/schema/Account.Description';

// import toast message

import { ShowToastEvent } from 'lightning/platformShowToastEvent';
 

export default class Lwc_0301_Eg3_CSC_Progr_Impera_createRecord extends LightningElement
{
    accName;
    accPhone;
    accFax;
    accIndustry;
    accRating;
    accType;
    accDescription;

    // methods and functions to capture data 

    capAccName(event)
    {
        this.accName = event.target.value;
    }

    capAccPhone(event)
    {
        this.accPhone = event.target.value;
    }

    capAccFax(event)
    {
        this.accFax = event.target.value;
    }

    capAccIndustry(event)
    {
        this.accIndustry = event.target.value;
    }

    capAccRating(event)
    {
        this.accRating = event.target.value;
    }

    capAccType(event)
    {
        this.accType = event.target.value;
    }

    capAccDescription(event)
    {
        this.accDescription = event.target.value;
    }


    saveMe(event)
    {
        // step 1 create fields mapping

        const fields ={};
        fields [ACC_NAM.fieldApiName] = this.accName;
        fields [ACC_PHN.fieldApiName] = this.accPhone;
        fields [ACC_FAX.fieldApiName] = this.accFax;
        fields [ACC_IND.fieldApiName] = this.accIndustry;
        fields [ACC_RAT.fieldApiName] = this.accRating;
        fields [ACC_TYP.fieldApiName] = this.accType;
        fields [ACC_DES.fieldApiName] = this.accDescription;


        // create record set

        const recordInput = {apiName :'Account', fields}


        // call imperative method to call  to save / create the record

        createRecord(recordInput).then(result=>{
                                                // alert('WOW!!!! Acount got created successfully with th e account Id' + result.id);

                                                const evt = new ShowToastEvent ({
                                                                                   title: 'Account Created !!!!',
                                                                                   message: 'WOW!!!! Acount is got created and thier Id is  : ' + result.id,
                                                                                   variant:'success',
                                                                                });
                                                                                   this.dispatchEvent(evt);
                                                })
                                 
                                .catch(error=>{
                                                 // alert('OOPS!!!! The Is Not Created Successfully '  + error);

                                                 const evt = new ShowToastEvent({
                                                                                   title:'Account Creation Failed....',
                                                                                   message:'OOPSS!!! Account Failed due to the ' + error,
                                                                                   variant:'error',
                                                                                });
                                                                                this.dispatchEvent(evt);
                                 });
    }

    clearMe(event)
    {
        this.accName='';
        this.accPhone='';
        this.accFax='';
        this.accIndustry='';
        this.accRating='';
        this.accType= '';
        this.accDescription= '';
    }

}