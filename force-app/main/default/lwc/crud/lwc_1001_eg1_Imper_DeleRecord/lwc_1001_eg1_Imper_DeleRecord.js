import { LightningElement, api } from 'lwc';
import { deleteRecord } from 'lightning/uiRecordApi';
import { NavigationMixin } from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { CloseActionScreenEvent } from 'lightning/actions';

export default class Lwc_1001_eg1_Imper_DeleRecord extends NavigationMixin(LightningElement) {

    @api recordId;
    @api objectApiName;

    async handleDeleteRecord() {
        try {
            await deleteRecord(this.recordId);

            // ✅ Toast first
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Record deleted successfully.',
                    variant: 'success'
                })
            );

            // ✅ CLOSE record context (THIS IS THE FIX)
            this.dispatchEvent(new CloseActionScreenEvent());

            // ✅ Navigate AFTER closing
            setTimeout(() => {
                this[NavigationMixin.Navigate]({
                    type: 'standard__objectPage',
                    attributes: {
                        objectApiName: this.objectApiName,
                        actionName: 'home'
                    }
                });
            }, 0);

        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message: error.body?.message || error.message,
                    variant: 'error'
                })
            );
        }
    }
}