import { LightningElement } from 'lwc';

export default class Lwc_30_11_area_of_triangle extends LightningElement 
{
    Base;
    Height;
    area;


    CapBase(event){
        this.Base = event.target.value;
    }
    CapHeight(event){
        this.Height = event.target.value;
    }

    CalculateMe(event){
           this.area = 0.5 * this.Base * this.Height;  
    }

    ClearMe(event){
         this.Base= null;
         this.Height= null;
         this.area= null;
    } 
}