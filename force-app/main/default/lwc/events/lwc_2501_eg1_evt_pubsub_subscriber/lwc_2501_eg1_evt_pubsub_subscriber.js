import { LightningElement } from 'lwc';

// import pubsub component

import pubsub from 'c/pubsub'

export default class Lwc_2501_eg1_evt_pubsub_subscriber extends LightningElement 
{
    msgReceived;
    senderName;
    senderPhone;
    senderCity;

    // Hook to register the event

    connectedCallback()
    {
        this.register();
    }

    register()
    {
        pubsub.register('evtnotify', this.handleEvent.bind(this));
    }

    handleEvent(messageFromEvt)
    {
        this.msgReceived = messageFromEvt.message;
        this.senderName = messageFromEvt.senderName;
        this.senderPhone = messageFromEvt.PhoneNumber;
        this.senderCity = messageFromEvt.City;

    }



}