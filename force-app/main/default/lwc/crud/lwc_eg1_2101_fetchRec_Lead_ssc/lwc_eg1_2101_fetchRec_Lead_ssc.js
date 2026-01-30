import { LightningElement } from 'lwc';

import getRecord from '@salesforce/apex/apex_eg1_2101_fetchRec_Lead_ssc.getRecord'

export default class Lwc_eg1_2101_fetchRec_Lead_ssc extends LightningElement 
{
    column = [
                {label:'Name', fieldName:'Name', type:'text'},
                {label:'Title', fieldName:'Title', type:'text'},
                {label:'Company', fieldName:'Company' ,type:'text'},
                {label:'Email', fieldName:'Email', type:'email'},
                {label:'Status', fieldName:'Status', type:'text'},
                {label:'Phone', fieldName:'Phone', type:'phone'}
             ];

      data;
      error;
      
      searchTXT1;

      capSearch(event)
      {
        this.searchTXT1 = event.target.value;
      }

      handleSearch(event)
      {
        getRecord({searchtext : this.searchTXT1})
                                                 .then(result=> {
                                                                   this.data = result;
                                                                   this.error = undefined;
                                                                })

                                                 .catch(error =>{
                                                                   this.error = error;
                                                                   this.data = undefined;
                                                                });
                      
      }




}