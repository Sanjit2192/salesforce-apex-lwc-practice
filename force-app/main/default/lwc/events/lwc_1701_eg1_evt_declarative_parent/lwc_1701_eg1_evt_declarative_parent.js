import { LightningElement } from 'lwc';

export default class Lwc_1701_eg1_evt_declarative_parent extends LightningElement
{
    lbl ='Awaiting button click';
    vol =0;

    callme(event)
    {
        this.vol = this.vol + 1;
        this.lbl = event.detail;
    }

    callMe2(event)
    {
        this.vol = this.vol - 1;
        this.lbl = event.detail;
    }
}