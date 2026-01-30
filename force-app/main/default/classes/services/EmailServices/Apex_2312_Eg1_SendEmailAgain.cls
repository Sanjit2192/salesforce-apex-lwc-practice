public class Apex_2312_Eg1_SendEmailAgain 
{

    Public String EmailAdd    {get; set;}
    Public String EmailBody   {get; set;}
    Public String EmailSubject   {get; set;}
    
    Public String Msg    {get; set;}
    
    
    Public void sendEmail()
    {
        try
        {
            Messaging.SingleEmailMessage SE = New Messaging.SingleEmailMessage();
            List<String> toAddresses = New List<String>{EmailAdd};
            
            SE.setToAddresses(toAddresses);
            SE.setSubject(EmailSubject);
            SE.setHtmlBody(EmailBody);
        
            List<Messaging.SingleEmailMessage> EE = New List<Messaging.SingleEmailMessage>{SE};
            Messaging.SendEmail(EE);
            
            Msg = 'Email Sent....';
        }
        Catch(Exception E)
        {
            Msg = 'Email Sending Failed due to ' + E.getMessage();
        }
    }
}