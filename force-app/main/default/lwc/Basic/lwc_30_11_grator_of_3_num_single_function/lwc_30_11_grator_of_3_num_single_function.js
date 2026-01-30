import { LightningElement } from 'lwc';

export default class Lwc_30_11_grator_of_3_num_single_function extends LightningElement
 {
    Num1;
    Num2;
    Num3;
    Grator;
    
    CallMe(event)
    {
        // Capture the Id (Name) of the event source
        const eventName = event.target.name;

        if(eventName == 'N1')
        {
            this.Num1 = parseFloat(event.target.value);
        }
        else if(eventName == 'N2')
        {
            this.Num2 = parseFloat(event.target.value);
        }
         else if(eventName == 'N3')
        {
            this.Num3 = parseFloat(event.target.value);
        }

         else if(eventName == 'btn1')
        {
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

         else if(eventName == 'btn2')
        {
            this.Num1=null;
            this.Num2=null;
            this.Num3=null;
            this.Grator=null;
        }
    }
 }