import { LightningElement } from 'lwc';

export default class Lwc_30_11_grator_of_3_num extends LightningElement 
{

    Num1;
    Num2;
    Num3;
    Grator;

    CapNum1(event){
        this.Num1 = parseFloat(event.target.value);
    }
    CapNum2(event){
        this.Num2 = parseFloat(event.target.value);
    }
    CapNum3(event){
        this.Num3 = parseFloat(event.target.value);
    }

    CalcMe(event){
        if(this.Num1 >= this.Num2 && this.Num1 >= this.Num3){
            this.Grator = this.Num1;
            alert("The Grator Number is :" + this.Grator);
        }
        else if(this.Num2 >= this.Num1 && this.Num2 >=this.Num3){
            this.Grator = this.Num2;
            alert("The Grator Number is :" + this.Grator);
        }else{
            this.Grator = this.Num3;
            alert("The Grator Number is :" + this.Grator);
        }
    }

    ClearMe(event){
        this.Num1=null;
        this.Num2=null;
        this.Num3=null;
        this.Grator=null;
    }



}