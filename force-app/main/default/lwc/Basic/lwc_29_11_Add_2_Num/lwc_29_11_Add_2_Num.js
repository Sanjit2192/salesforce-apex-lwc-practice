import { LightningElement } from 'lwc';

export default class Lwc_29_11_Add_2_Num extends LightningElement
 {
    LTNum1;
    LTNum2;
    result1=null;

   

    CapNum1(event){
        this.LTNum1 = event.target.value;
    }
    CapNum2(event){
        this.LTNum2 = event.target.value;
    }

    AddMe(event){
        this.result1 = parseInt(this.LTNum1) + parseInt(this.LTNum2);
    }
    ClearMe(event){
        this.result1 ='';
        this.LTNum1 ='';
        this.LTNum2 ='';
    }

    HTNum1=null;
    HTNum2=null;
    result2=null;

    captureNum1(event){
        this.HTNum1 = event.target.value;
    }
    captureNum2(event){
        this.HTNum2 = event.target.value;
    }

    Addme1(event){
        this.result2 = parseInt(this.HTNum1) + parseInt(this.HTNum2);
    }
    ClearMe1(event){
        this.HTNum1 = null;
        this.HTNum2 = null;
        this.result2 = null; 
    }
 }