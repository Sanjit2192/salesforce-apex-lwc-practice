public class Apex_2912_Eg1_SendEmailAura
{
    @AuraEnabled
    Public Static String SendEmail(String toAddresses ,String CCADD, String BccAdd, String Subject, String Body)
    {
        String Msg;
        
        Try
        {
            // Initaialize messaging Namespace
            
            Messaging.SingleEmailMessage mail = New Messaging.SingleEmailMessage();
            
            // Collect All the required Data for email
            
            List<String> toAdd = New List<String>{toAddresses};
            List<String> myEmailCC = New List<String>{CCADD};
            List<String> myEmailbcc = New List<String>{BccAdd};
                
            String subject1 =Subject;
                
            String body1 = Body + '<p></p> <b> Regards </b> <p></p> <b> Batch OF171 </b>  <p></p> <b> Sanjit Lokare </b>'  ;  
                
            // compose the email
            
            mail.setToAddresses(toAdd);
            mail.setCcAddresses(myEmailCC);
            mail.setBccAddresses(myEmailbcc);
            
            
            mail.setSubject(subject1);
            mail.setHtmlBody(body1);
            
            // Send Email
            
            List<Messaging.SingleEmailMessage> SE = New List<Messaging.SingleEmailMessage>{mail};
            Messaging.SendEmail(SE);
            
            Msg = 'Email Send Succesfully';
            
        }
        Catch(Exception E)
        {
            Msg='Email Not Sent Succesfully due to ' + E.getMessage();
        }
        Return Msg;
    }
}