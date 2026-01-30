import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

import ACC_NAME from '@salesforce/schema/Account.Name';
import ACC_PHONE from '@salesforce/schema/Account.Phone';
import ACC_FAX from '@salesforce/schema/Account.Fax';
import ACC_RATING from '@salesforce/schema/Account.Rating';
import ACC_INDUSTRY from '@salesforce/schema/Account.Industry';
import ACC_DESC from '@salesforce/schema/Account.Description';

export default class Lwc_1511_eg2_getRecord_account extends LightningElement {
    @api recordId;

    @wire(getRecord, { 
        recordId: '$recordId', 
        fields: [ACC_NAME, ACC_PHONE, ACC_FAX, ACC_RATING, ACC_INDUSTRY, ACC_DESC] 
    }) 
    record;

    
    get hasData() {
        return this.record && this.record.data;
    }

    get accName() { return getFieldValue(this.record.data, ACC_NAME); }
    get accPhone() { return getFieldValue(this.record.data, ACC_PHONE); }
    get accFax() { return getFieldValue(this.record.data, ACC_FAX); }
    get accRating() { return getFieldValue(this.record.data, ACC_RATING); }
    get accIndustry() { return getFieldValue(this.record.data, ACC_INDUSTRY); }
    get accDescription() { return getFieldValue(this.record.data, ACC_DESC); }
}