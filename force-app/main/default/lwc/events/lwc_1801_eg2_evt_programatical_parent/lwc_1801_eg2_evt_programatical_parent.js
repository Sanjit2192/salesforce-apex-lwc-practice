import { LightningElement } from 'lwc';

export default class Lwc_1801_eg2_evt_programatical_parent extends LightningElement 
{
    vol = 0;

    labell='Awaiting button click';

    // call constructor

    constructor()
    {
        super();
        this.template.addEventListener('evtvolincrease', this.CallMe.bind(this));
        this.template.addEventListener('evtvoldecrease', this.CallMe2.bind(this));
    }

    CallMe(event)
    {
       //  alert('Hello, I am Parent and I heard the click in child');

       this.labell = event.detail;
       this.vol = this.vol + 1; 
    }

    CallMe2(event)
    {
        this.labell = event.detail;
        this.vol = this.vol - 1;
    }
}