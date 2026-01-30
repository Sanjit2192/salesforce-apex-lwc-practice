import { LightningElement, wire, track } from 'lwc';
import { createRecord } from 'lightning/uiRecordApi';
import { getPicklistValues, getObjectInfo } from 'lightning/uiObjectInfoApi';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import LEAD_OBJECT from '@salesforce/schema/Lead';
import FIRST_NAME from '@salesforce/schema/Lead.FirstName';
import LAST_NAME from '@salesforce/schema/Lead.LastName';
import PHONE from '@salesforce/schema/Lead.Phone';
import EMAIL from '@salesforce/schema/Lead.Email';
import FAX from '@salesforce/schema/Lead.Fax';
import COMPANY from '@salesforce/schema/Lead.Company';
import INDUSTRY from '@salesforce/schema/Lead.Industry';
import RATING from '@salesforce/schema/Lead.Rating';
import STATUS from '@salesforce/schema/Lead.Status';

export default class Lwc_CreateLead_UI extends LightningElement {
    // Form variables
    FirstName = ''; LastName = ''; Phone = ''; Email = ''; 
    Fax = ''; Company = ''; Industry = ''; Rating = ''; Status = '';

    // Picklist options
    industryOptions = []; ratingOptions = []; statusOptions = [];
    
    @track showSpinner = false;

    @wire(getObjectInfo, { objectApiName: LEAD_OBJECT }) 
    leadInfo;

    @wire(getPicklistValues, { recordTypeId: '$leadInfo.data.defaultRecordTypeId', fieldApiName: INDUSTRY }) 
    wiredIndustry({ data }) { if (data) this.industryOptions = data.values; }

    @wire(getPicklistValues, { recordTypeId: '$leadInfo.data.defaultRecordTypeId', fieldApiName: RATING }) 
    wiredRating({ data }) { if (data) this.ratingOptions = data.values; }

    @wire(getPicklistValues, { recordTypeId: '$leadInfo.data.defaultRecordTypeId', fieldApiName: STATUS }) 
    wiredStatus({ data }) { if (data) this.statusOptions = data.values; }

    // Handlers (Simplified)
    capFirstName(e) { this.FirstName = e.target.value; }
    capLastName(e) { this.LastName = e.target.value; }
    capPhone(e) { this.Phone = e.target.value; }
    capEmail(e) { this.Email = e.target.value; }
    capFax(e) { this.Fax = e.target.value; }
    capCompany(e) { this.Company = e.target.value; }
    capIndustry(e) { this.Industry = e.target.value; }
    capRating(e) { this.Rating = e.target.value; }
    capStatus(e) { this.Status = e.target.value; }

    handleSaveBtn() {
        this.showSpinner = true;

        const fields = {
            [FIRST_NAME.fieldApiName]: this.FirstName,
            [LAST_NAME.fieldApiName]: this.LastName,
            [PHONE.fieldApiName]: this.Phone,
            [EMAIL.fieldApiName]: this.Email,
            [FAX.fieldApiName]: this.Fax,
            [COMPANY.fieldApiName]: this.Company,
            [INDUSTRY.fieldApiName]: this.Industry,
            [RATING.fieldApiName]: this.Rating,
            [STATUS.fieldApiName]: this.Status
        };

        const recordInput = { apiName: LEAD_OBJECT.objectApiName, fields };

        createRecord(recordInput)
            .then(result => {
                this.showSpinner = false;
                this.dispatchEvent(new ShowToastEvent({
                    title: 'Success',
                    message: 'Lead created! ID: ' + result.id,
                    variant: 'success'
                }));
                this.handleClearBtn();
            })
            .catch(error => {
                this.showSpinner = false;
                this.dispatchEvent(new ShowToastEvent({
                    title: 'Error',
                    message: error.body.message,
                    variant: 'error'
                }));
            });
    }

    handleClearBtn() {
        this.FirstName = ''; this.LastName = ''; this.Phone = '';
        this.Email = ''; this.Fax = ''; this.Company = '';
        this.Industry = ''; this.Rating = ''; this.Status = '';
    }
}