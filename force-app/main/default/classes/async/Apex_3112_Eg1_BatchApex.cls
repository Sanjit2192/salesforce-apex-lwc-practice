public class Apex_3112_Eg1_BatchApex Implements Database.Batchable<sObject>
{
    Public List<Account> start(Database.BatchableContext bc)
    {
        List<Account> AL = [Select Id,Name From Account where Name LIKE 'Uni%'];
        Return AL;
    }

    Public Void execute(Database.BatchableContext bc, List<Account> BTCH)
    {
      // Database.Delete(BTCH, false);    // Non Atomic Statemnets   ----> Everyting Or Something
         Delete BTCH;                 // Atomoic DML Statemen     ----> Nothing or Everything
    }
    
    Public Void finish(Database.BatchableContext bc)
    {
        // Here We can write -- Runs once everything is done (good for sending a summary email).
        
        Messaging.SingleEmailMessage mail = New Messaging.SingleEmailMessage();
        
        List<String> toAddresses = New List<String>{'sanjitlokare143@gmail.com'};
        mail.setToAddresses(toAddresses);  
        mail.setSubject('Batch Process Completed: Account Cleanup');
        mail.setPlainTextBody('The batch job to delete accounts containing "Technology" has finished successfully.');
        
        Messaging.SendEmail(New Messaging.SingleEmailMessage[]{mail});
        // Messaging.sendEmailResult[] result = Messaging.SendEmail(New Messaging.SingleEmailMessage[] {mail});
        
          
    }
}