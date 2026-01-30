import { LightningElement } from 'lwc';

// import pubsub component

import pubsub from 'c/pubsub'

export default class Lwc_2501_eg1_evt_pubsub_publisher extends LightningElement 
{
    msg;
    name;

    capMessage(event)
    {
        this.msg = event.target.value;
    }

    capSenderName(event)
    {
        this.name = event.target.value;
    }

    handleSend(event)
    {
        // compose the message - json string

        let message = {
                        'message' :this.msg,
                        'senderName' : this.name,
                        'PhoneNumber' : '8080237559',
                        'City' : 'Pune'
                      };

        // publish - fire the event

        pubsub.fire('evtnotify', message);

    }
}