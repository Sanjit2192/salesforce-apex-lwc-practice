public class Apex_0501_Eg1_BatchApex Implements Database.Batchable<sObject>, Database.Stateful
{
    // wrapper class
    Public Class ACCErr
    {
        Public Account Acc;
        Public String Error;
    }
    
    Public List<Account> ADEL;
    Public List<ACCErr> A_NOT_DELL;
    
    Public Apex_0501_Eg1_BatchApex()   // constructor
    {
        A_NOT_DELL = New List<ACCErr>();
        ADEL = New List<Account>();
    }

    

    Public List<Account> start(Database.BatchableContext bc)
    {
        return [Select Id, Name From Account where Name LIKE '%A 550.0%'];
    }
    
    Public Void execute(Database.BatchableContext bc, list<Account>BTCH)
    {
        
        
        For(Account EA : BTCH)
        {
            Try
            {
                Delete EA ;
                ADEL.Add(EA);
            }
            Catch(Exception E)
            {
                ACCErr AE = New ACCErr();
                AE.Acc = EA;
                AE.Error = E.getMessage();
                A_NOT_DELL.Add(AE);
            }
        }
    }
    
    Public Void finish(Database.BatchableContext bc)
    {
        
        
     //   String errorMsg='';
      //  For(ACCErr EAE : A_NOT_DELL)
      //  {
      //      errorMsg = errorMsg + '<b>Account Id : </b>' + EAE.Acc.Id + '<p></p>' +
     //                  '<b>Account Name: </b>' + EAE.ACC.Name + '<p></p>' +
      //                 '<b></b>' + EAE.Error + '<p></p> *************************************************************************';
     //   }
     //   
     
        
        AsyncApexJob A = [Select Status, NumberOfErrors from AsyncApexJob where  id=:bc.getJobId()];
        
        
        Apex_2312_Eg1_SendEmailAgain EML =  New Apex_2312_Eg1_SendEmailAgain();
        
        EML.EmailAdd = 'sanjitlokare143@gmail.com';
        EML.EmailSubject = 'Batch Process Complete: Account Deletion Report ' + A.status + ' with ' + A.NumberOfErrors + ' Errors . Account Deleted: ' + ADEL.size() + ' Account Not Deleted: '+ A_NOT_DELL.size();
        
        String body ='<h3>Batch Deletion Summary</h3>';
        
        body += '<p><b>Deleted Accounts:</b> ' + ADEL.size() + '</p>';
        body += '<p><b>Failed Deletions:</b> ' + A_NOT_DELL.size() + '</p>';
        
        if (!A_NOT_DELL.isEmpty())
        {
            body += '<br/><b>Failure Details:</b><br/>';
            for (ACCErr err : A_NOT_DELL)
            {
                body += '<b>Account Id:</b> ' + err.Acc.Id + '<br/>';
                body += '<b>Account Name:</b> ' + err.Acc.Name + '<br/>';
                body += '<b>Error:</b> ' + err.Error + '<br/>';
                body += '----------------------------------<br/>';
            }
        }
        
        EML.EmailBody = body;
        EML.sendEmail();
        
    }
}