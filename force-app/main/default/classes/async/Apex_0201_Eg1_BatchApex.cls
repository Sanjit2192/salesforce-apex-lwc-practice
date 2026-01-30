public class Apex_0201_Eg1_BatchApex Implements Database.Batchable<sObject>, Database.Stateful
{

    Public class deleteResultWrapper
    {
        Public String recordId;
        Public String accountName;
        Public String accountPhone;
        public String accountRating;
        Public string accountType;
        Public String status;
        public String errorMessage;
    }
    
   
    Public List<deleteResultWrapper> resultSummary = New List<deleteResultWrapper>();
    
    Public List<Account> start(Database.BatchableContext bc)
     {
        Return [Select Id, Name, Phone, Rating, Type From Account Where Name LIKE 'Wipro%'];
     }
    
    Public Void execute(Database.BatchableContext bc, List<Account> BTCH)
    {
        Database.DeleteResult[] result = Database.Delete(BTCH, False);
        
        for(integer i =0; i< result.size(); i++)
        {
            deleteResultWrapper wrapper = new deleteResultWrapper();
            wrapper.recordId = BTCH[i].Id;
            wrapper.accountName = BTCH[i].Name;
            wrapper.accountPhone = BTCH[i].Phone;
            wrapper.accountRating = BTCH[i].Rating;
            wrapper.accountType = BTCH[i].Type;
            
            
            if(result[i].isSuccess())
            {
               wrapper.status= 'Success';
               wrapper.errorMessage ='NA';
            }
            else
            {
               wrapper.status = 'FAILED';
            
               List<String> errors = New List<String>();
            
               for(Database.error err : result[i].getErrors())
               {
                  errors.Add(err.getMessage());
               }
                wrapper.errorMessage = String.Join(Errors,', ');
            }
            
            resultSummary.Add(wrapper);
        }
    }
    
    Public Void finish(Database.BatchableContext bc)
    {
        // prepare CSV Content from our Wrapper list
        
        String csvHeader = 'Record ID, Account Name, Account Phone, Account Rating, Account Type, Status, Error Message\n';
        String csvBody='';
        Integer successCount = 0;
        Integer failedCount =0;
        
        for(deleteResultWrapper dw : resultSummary)
        {
            if(dw.status=='Success')
            {
                successCount++;
            }
            else
            {
                failedCount++;
            }
            
            csvBody +='"'+ dw.recordId + '","'+ dw.accountName + '","'+ dw.accountPhone + '","' + dw.accountRating + '","'+ dw.accountType + '","'+ dw.status + '","'+ dw.errorMessage + '"\n';
        }
        
        String finalContent = csvHeader + csvBody;
         
        // Create an Email
        
        Messaging.SingleEmailMessage mail = New Messaging.SingleEmailMessage();
        mail.setToAddresses(new List<String>{'sanjitlokare143@gmail.com','sanjitlokare2192@gmail.com'});
        mail.setSubject('Batch Process Complete: Account Deletion Report');
        
        mail.setPlainTextBody('The Account cleanup batch has finished.\n\n'+'Total Processed:' +resultSummary.size() + '\n' + 'Successful:'+ successCount+ '\n'+'Failed: ' + failedCount + '\n\n' + 
                             'Please see the attached CSV for full details.');
        
        // create an attachments
        
        Messaging.EmailFileAttachment csvAttach = New Messaging.EmailFileAttachment();
        Blob csvBlob = Blob.valueOf(finalContent);
        csvAttach.setFileName('Account_Deletion_Results.csv');
        csvAttach.setBody(csvBlob);
        csvAttach.setContentType('text/csv');
        
        mail.setFileAttachments(New Messaging.EmailFileAttachment[]{csvAttach});
        
        // send Email
        Messaging.SendEmailResult[] result1 = Messaging.SendEmail(New Messaging.SingleEmailMessage[]{mail});
        // Messaging.sendEmail(New Messaging.SingleEmailMessage[]{mail});
    } 
}