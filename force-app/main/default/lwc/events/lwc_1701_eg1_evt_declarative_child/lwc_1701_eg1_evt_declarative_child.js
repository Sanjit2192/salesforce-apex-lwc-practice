import { LightningElement } from 'lwc';

export default class Lwc_1701_eg1_evt_declarative_child extends LightningElement 
{
    msg;

    capMsg(event)
    {
        this.msg = event.target.value;
    }

    IncMe(event)
    {
        // create event

        const inc = new CustomEvent('eventinc',{detail : this.msg });  // doesnt contain any capital letter , no special character, no number

        // Dispatch Event(fire)
        this.dispatchEvent(inc);
    }

    DecMe(event)
    {
        this.dispatchEvent(new CustomEvent('eventdec', {detail : 'Decreasing Volume' }));

    }
}