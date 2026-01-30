import { LightningElement } from 'lwc';

export default class Lwc_1801_eg2_evt_programatical_child extends LightningElement 
{
    msgg;

    msg(event)
    {
        this.msgg = event.target.value;
    }

    handleIncrease(event)
    {
        // create event and dispatch it.... -- whenever this button is click this event will fire
               
        this.dispatchEvent(new CustomEvent('evtvolincrease', {detail:'Increase', bubbles :true, composed:true}));
    }

    handleDecrease(event)
    {
        this.dispatchEvent(new CustomEvent('evtvoldecrease',{detail:'Decrease', bubbles:true, composed:true}));
    }
}