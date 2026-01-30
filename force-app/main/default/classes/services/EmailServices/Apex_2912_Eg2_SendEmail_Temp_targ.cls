public class Apex_2912_Eg2_SendEmail_Temp_targ 
{
    Public static Void SendEmail()
    {
        String Msg;

        Try
        {
                      
             Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
    
             // contact id---->toAddress
            
             mail.setTargetObjectId('003gK00000Ff3SjQAJ');
            
             // mail.setSubject('Happy New Year');    //  not alllowed with template
             
             // Email Template Id
              
             mail.setTemplateid('00XgK000009T9nW');
            
             // Do  create activity
             
             mail.setSaveAsActivity(true);
            
             Messaging.SendEmail(New List<Messaging.SingleEmailMessage>{mail});
        
             Msg='Email Sent Succesfully';
             System.Debug(Msg);
        }
        Catch(Exception E)
        {
            Msg = 'Email not Sent..' + E.getMessage();
            System.Debug(Msg);
        }
        
    }
}