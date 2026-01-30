import { LightningElement } from 'lwc';

export default class Lwc_1701_eg2_evet_declarative_parent_datadisplay extends LightningElement 
{
    EmpName;
    EmpPhone;
    EmpSalary;
    EmpCity;
    EmpCountry;

    callChild(event)
    {
        this.EmpName = event.detail.nam;
        this.EmpPhone = event.detail.phn;
        this.EmpSalary = event.detail.salary;
        this.EmpCity = event.detail.city;
        this.EmpCountry = event.detail.country;
        
    }

    callclear(event)
    {
        this.EmpName = null;
        this.EmpPhone =null;
        this.EmpSalary =null;
        this.EmpCity = null;
        this.EmpCountry = null;
    }
}