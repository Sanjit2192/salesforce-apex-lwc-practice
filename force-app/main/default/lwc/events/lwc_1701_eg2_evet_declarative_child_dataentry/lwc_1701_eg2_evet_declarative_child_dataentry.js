import { LightningElement } from 'lwc';

export default class Lwc_1701_eg2_evet_declarative_child_dataentry extends LightningElement
{
    EmpName;
    EmpPhone;
    EmpSalary;
    EmpCity;
    EmpCountry;


    capName(event)
    {

        this.EmpName = event.target.value;
    }

    capPhone(event)
    {
        this.EmpPhone = event.target.value;
    }

    capSalary(event)
    {
        this.EmpSalary = event.target.value;
    }

    capCity(event)
    {
        this.EmpCity = event.target.value;
    }

    capCountry(event)
    {
        this.EmpCountry = event.target.value;
    }

    handleSubmit(event)
    {
        this.dispatchEvent(new CustomEvent('eventemp', {detail : {nam : this.EmpName, phn :this.EmpPhone, salary:this.EmpSalary, city:this.EmpCity, country: this.EmpCountry}}));
    }

    handleClear(event)
    {
        this.EmpName =null;
        this.EmpPhone =null
        this.EmpSalary = null;
        this.EmpCity =null;
        this.EmpCountry = null;


        this.dispatchEvent(new CustomEvent('eventclear'));
    }
}