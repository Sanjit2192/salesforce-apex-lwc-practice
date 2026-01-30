import { LightningElement } from 'lwc';

alert('Hi hello Welcome to LWC Classes');
export default class Lwc_2311_eg1_vardeclaration extends LightningElement 
{    
    nam='sanjit lokare';
    age=23;
    subme()
    {
        alert('Hi good morning');
        this.nam='Sanjit Lokare from Pune';
    }

}