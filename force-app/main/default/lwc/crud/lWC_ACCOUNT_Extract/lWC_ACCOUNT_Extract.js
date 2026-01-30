import { LightningElement, wire } from 'lwc';

import GetAccount from '@salesforce/apex/CL_Account_Fetch_Wire.GetAccount'

export default class LWC_ACCOUNT_Extract extends LightningElement
 {
    @wire(GetAccount) siddu;
 }