import { LightningElement, wire } from 'lwc';

import getAccounts from '@salesforce/apex/apex_1412_eg1_getAccount_wire.getAccounts'


export default class Lwc_1412_eg1_getAccount_wire extends LightningElement 
{
    searchtxt;
    searchtxt2;

    myData;
    myError;

    // create a coloumn for table at loading

    columns = [
                 {label:"Name", fieldName:'Name', type:'text'},
                 {label:"Phone Number", fieldName:'Phone', type:'text'},
                 {label:"Fax", fieldName:'Fax', type:'phone'},
                 {label:"Industry", fieldName:'Industry', type:'text'},
                 {label:"Rating", fieldName:'Rating', type:'text'},
                 {label:"Description", fieldName:'Description', type:'text'}
              ];



    capSearchText(event)
    {

        this.searchtxt = event.target.value;
    }

    getMe(event)
    {
        this.searchtxt2 =this.searchtxt;
    }

    Object = function(obj)
    {
        let size=0, key;

        for(key in obj)
        {
            if(obj.hasOwnProperty(key))
            {
                size ++;
            }
        };
        return size;

    }

    // acc is a property that holds both data + error 

    @wire(getAccounts,{searchtxt :'$searchtxt2' }) acc;


    //   wire a function

    @wire(getAccounts,{searchtxt :'$searchtxt2' })
     function({data,error})
     {
        if(Object(data).length > 5)
        {
            this.myData = data;
        }
        else
        {
            this.myError = 'No Data to Display';
        }

     };
}