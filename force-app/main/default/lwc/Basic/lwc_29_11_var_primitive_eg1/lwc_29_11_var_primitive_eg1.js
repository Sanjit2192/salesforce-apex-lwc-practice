import { LightningElement } from 'lwc';

export default class Lwc_29_11_var_primitive_eg1 extends LightningElement 
{
    myName = 'Sanjit Lokare';
    myName2 = 'Pratik Lokare';

    callme(){
        
        this.myName = 'Sarthak Lokare';
    }
    callme2(){
        this.myName2 = 'Om Lokare';
    }





}