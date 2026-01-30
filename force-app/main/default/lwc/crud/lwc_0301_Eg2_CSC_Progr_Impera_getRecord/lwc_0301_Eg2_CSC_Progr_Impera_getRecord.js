import { LightningElement ,api, wire} from 'lwc';

//  Import the imperative methods
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

// Import all the required fields participiting in the transaction.

import NAME_FIELD from '@salesforce/schema/Opportunity.Name';
import STAGE_FIELD from '@salesforce/schema/Opportunity.StageName';

import AMOUNT_FIELD from '@salesforce/schema/Opportunity.Amount';

import PROB_FIELD from '@salesforce/schema/Opportunity.Probability';


export default class Lwc_0301_Eg2_CSC_Progr_Impera_getRecord extends LightningElement
{

 @api recordId;

 @wire(getRecord, {recordId:'$recordId', fields:[NAME_FIELD, STAGE_FIELD, AMOUNT_FIELD, PROB_FIELD]}) allData;

 get OppName()
 {
    return getFieldValue(this.allData.data, NAME_FIELD);
 }

 get OppStage()
 {
    return getFieldValue(this.allData.data,STAGE_FIELD);
 }

 get OppAmount()
 {
    return getFieldValue(this.allData.data,AMOUNT_FIELD);
 }

 get OppProbability()
 {
    return getFieldValue(this.allData.data,PROB_FIELD);
 }
 }