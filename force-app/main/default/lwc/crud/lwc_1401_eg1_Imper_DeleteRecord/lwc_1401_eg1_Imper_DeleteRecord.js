import { LightningElement , api} from 'lwc';

import { deleteRecord } from 'lightning/uiRecordApi';
import { NavigationMixin } from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class Lwc_1401_eg1_Imper_DeleteRecord extends LightningElement 
{
     @api recordId;
     @api objectApiName;


     async handleDeleteRecord() {
        // 1. Capture info before the component starts to unmount
        const idToDelete = this.recordId;
        const objName = this.objectApiName;

        // 2. Navigate away IMMEDIATELY
        // We go to the "Home" or "List" page first so the user is safe
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: objName,
                actionName: 'home'
            }
        });

        // 3. Add a tiny delay (200ms) to give the UI time to switch pages
        // Then perform the actual deletion in the background
        setTimeout(async () => {
            try {
                await deleteRecord(idToDelete);

                // 4. Success Toast
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Success',
                        message: 'Record deleted successfully.',
                        variant: 'success'
                    })
                );
            } catch (error) {
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Error',
                        message: 'Record was not deleted: ' + (error.body ? error.body.message : error.message),
                        variant: 'error'
                    })
                );
            }
        }, 200); 
    }
}