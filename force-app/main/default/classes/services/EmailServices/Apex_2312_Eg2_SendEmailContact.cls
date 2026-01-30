public class Apex_2312_Eg2_SendEmailContact 
{
    Public Void SendEmailContact()
    {
        // Create a new email object (the envelope). Initialize the messaging Namespace
         
        Messaging.SingleEmailMessage SendECont = New Messaging.SingleEmailMessage();
        
        // collect all the info required to Send Email  --> Set the recipient's address
        List<Contact> contactList = [Select FirstName, LastName, Email, Phone, MobilePhone from Contact where Phone='08080237559']; 
        
        For(Contact EC : contactList)
        {
            List<String> toAddresses = New List<String>{EC.Email};
            String subject = 'Hi' + EC.FirstName + ' ' + EC.LastName + 'Good Morning';
            String body = 'Hi' + EC.FirstName + ' ' + EC.LastName + 'Good Morning, Wlwcome to SAlesforce APex Class . Thos Email is Send From Apex ';
            
            SendECont.setToAddresses(toAddresses);
            SendECont.setSubject(subject);
            SendECont.setPlaintextBody(body);
            
            Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.singleEmailMessage[] {SendECont} );
              //  Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[] { SE });
              //  
            
                 if (results[0].success) 
                 {
                   System.debug('Email sent successfully!');
                 } 
                 else
                 {
                   System.debug('Email failed to send: ' + results[0].errors[0].message);
                 } 
                
            
            
        }
    }

}