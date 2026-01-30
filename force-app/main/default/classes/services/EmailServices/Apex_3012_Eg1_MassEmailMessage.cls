public class Apex_3012_Eg1_MassEmailMessage 
{
    Public Static Void SendMassEmail_Contact()
    {
        // step 1---> Initialze the object
        
        Messaging.MassEmailMessage mail = New Messaging.MassEmailMessage();
        
        // collect all required data for the email

        List<Id> CID = New List<Id>();
        
        for(Contact EC : [Select Id From Contact WHERE Phone ='08080237559'])
        {
            CID.add(EC.Id);
        }
        
        ContentVersion cv =  [SELECT Id FROM ContentVersion WHERE Title = '1st year result' AND IsLatest = true];
        
        EmailTemplate ET = [Select Id From EmailTemplate Where Name ='Welcome Contact'];
        
        // Composed the Email..
        
        mail.setTargetObjectIds(CID);
        mail.setTemplateId(ET.Id);
        
        
        
        Messaging.SendEmailResult[] result = Messaging.SendEmail(New Messaging.MassEmailMessage[] {mail});
        
        if(result[0].isSuccess())
        {
            System.debug('Email sent successfully!');
        }
        else
        {
            System.debug('Email failed to send: ' + result[0].getErrors()[0].getMessage());
        }
    }
}