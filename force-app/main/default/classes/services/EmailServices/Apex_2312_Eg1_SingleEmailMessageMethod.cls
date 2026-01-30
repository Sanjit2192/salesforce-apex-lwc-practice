public class Apex_2312_Eg1_SingleEmailMessageMethod 
{
    @future
    public static Void SendEmail()
    {
        
        // Create a new email object (the envelope). Initialize the messaging Namespace
          
        Messaging.SingleEmailMessage SE = New Messaging.SingleEmailMessage();

        // collect all the info required to Send Email  --> Set the recipient's address
        
        List<String> toAddresses = New List<String>{'sanjitlokare143@gmail.com'};
            
        // Set the Subject line
        String subject = 'Hi Good Morning - click on the below link';
        String Body = 'You are receiving this email because you are subscribed to this. If you want to unsubscribe the receiving email CLICK on the unsubscribe button';
        
        SE.setToAddresses(toAddresses);
        SE.setBccAddresses(new List<String>{'sanjitlokare0356@gmail.com'});
        SE.setCCAddresses(new List<String>{'sanjitlokare2192@gmail.com'});
        SE.setSubject(subject);
        SE.setPlainTextBody(Body);
        SE.setHtmlBody('<b>We will Take Action On You If You unsubscribe the channel..</b> <p></p> <b>Regards:Sanjit Lokare</b>');
        
       // List<Messaging.SingleEmailMessage> EEEE = New List<Messaging.SingleEmailMessage>(SE);
        // Messaging.SendEmail(EEEE);
        
        Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[] { SE });
        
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