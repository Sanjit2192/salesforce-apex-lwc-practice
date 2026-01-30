import { LightningElement } from 'lwc';

export default class Lwc_1801_eg1_hooks extends LightningElement 
{
    // 1st constructor

    constructor()
    {
        super();
        alert('LWC LIFE CYCLE STAGE 1 - ===> CREATION  ---- Constructor is Executed');
    }

    // 2nd stage -- ConnectedCallBack Stage

    connectedCallback()
    {
        alert('LWC LIFE CYCLE STAGE 1 - ===> CREATION  ---- connectedCallback is Executed');  // Runs when component is inserted into the DOM
        // Best place to: Call Apex ,Subscribe to events ,Initialize data
    }

    // 3rd stage - lwc refresh - rendered stage

    renderedCallback()
    {
        alert('LWC LIFE CYCLE STAGE 1 - ===> Rendered  ---- renderedCallback is Executed');
    }

    // 4th stage -  error handling 

    errorCallback(error, stack)
    {
        // Runs when an error occurs in child component    -- -Used for error handling

        alert('LWC LIFE CYCLE STAGE 1 - ===> Error  ---- errorCallback is Executed');
    }

    // 5th stage  - disconnected callback 

    disconnectedCallback()
    {
        alert('LWC LIFE CYCLE STAGE 1 - ===> Disconnected  ---- disconnectedCallback is Executed');
    }


}