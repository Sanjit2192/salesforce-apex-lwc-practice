import { LightningElement } from 'lwc';

export default class Lwc_2401_eg1_evt_progra_parent_dataentry extends LightningElement 
{
    emplName;
    emplCity;
    emplSalary;
    emplId;

    constructor()
    {
        super();
        this.template.addEventListener('eventempl', this.handleSubmit.bind(this));
        this.template.addEventListener('eventclear', this.handleClear.bind(this));
    }

    handleSubmit(event)
    {
        this.emplName = event.detail.enam;
        this.emplCity = event.detail.ecity;
        this.emplSalary = event.detail.esalary;
        this.emplId = event.detail.eId;

    }

    handleClear(event)
    {
        this.emplName = null;
        this.emplCity = null;
        this.emplSalary = null;
        this.emplId = null;
    }

}