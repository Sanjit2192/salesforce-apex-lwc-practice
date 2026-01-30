import { LightningElement } from 'lwc';

export default class Lwc_2401_eg1_evt_progra_child_dataentry extends LightningElement 
{
    empName;
    empCity;
    empSalary;
    empId;

    capName(event)
    {
        this.empName = event.target.value;
    }

    capCity(event)
    {
        this.empCity = event.target.value;
    }

    capSalary(event)
    {
        this.empSalary = event.target.value;
    }

    capId(event)
    {
        this.empId = event.target.value;
    }


    handleSubmit(event)
    {
        this.dispatchEvent(new CustomEvent ('eventempl', {detail :{enam:this.empName, esalary:this.empSalary, ecity:this.empCity, eId:this.empId}, bubbles:true, composed:true}));
    }

    handleClear(event)
    {
        this.empName=null;
        this.empCity=null;
        this.empSalary=null;
        this.empId=null;

        this.dispatchEvent(new CustomEvent ('eventclear', {bubbles:true, composed:true}));
    }
}