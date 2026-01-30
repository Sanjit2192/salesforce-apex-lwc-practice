import { LightningElement } from 'lwc';

export default class Lwc_0512_grator_smaller_number extends LightningElement {

    handleFocus() {
    console.log("User clicked inside input");
}

handleBlur() {
    console.log("User left the input");
}

handleChange() {
    console.log("Final value changed");
}

handleTyping() {
    console.log("User is typing...");
}

}