public class Apex_0201_Eg2_BatchApex Implements Database.Batchable<sObject>, Database.Stateful
{
    
    Public Class wrapperClass
    {
        public String recordId;
        public String accountName;
        public String accountPhone;
        public String accountType;
        public String accountRating;
        public String status;
        public String errorMessage;
    }
    
    Public List<wrapperClass> wrapperList = New List<wrapperClass>();
    
    
    Public List<Account> start(Database.BatchableContext bc)
    {
        Return [Select Id, Name, Phone, Type, Rating From Account Where Name LIKE 'Isk%'];
    }
    
    Public Void execute(Database.BatchableContext bc, List<Account>BTCH)
    {
        Database.DeleteResult[] result = Database.Delete(BTCH, False);
        
        for(Integer i=0; i<result.size(); i++)
        {
            wrapperClass wrapper = new wrapperClass();
            wrapper.recordId = BTCH[i].Id;
            wrapper.accountName =BTCH[i].Name;
            wrapper.accountPhone =BTCH[i].Phone;
            wrapper.accountType =BTCH[i].Type;
            wrapper.accountRating =BTCH[i].Rating;
            
            if(result[i].isSuccess())
            {
                wrapper.status = 'Success';
                wrapper.errorMessage = 'N/A';
            }
            else
            {
                wrapper.status = 'Failed';
                
                List <String> errors = New List<String>();
                
                for(Database.error err : result[i].getErrors())
                {
                    errors.Add(err.getMessage());  
                }
                
                wrapper.errorMessage = String.join(errors, ', ');
            }
            
            wrapperList.Add(wrapper);
        }
    }
    
    Public Void finish(Database.BatchableContext bc)
    {
        // prepare csv 

        String csvHeader ='Record Id, Account Name, Account Phone, Account Type, Account Rating, Status, Error Message\n';
        String csvBody ='';
        
        Integer successCount= 0;
        Integer failedCount =0;
        
        for(wrapperClass allList : wrapperList)
        {
            if(allList.status=='Success')
            {
                successCount++;
            }
            else
            {
                failedCount++;
            }
            
            csvBody +='"'+ allList.recordId +'","'
                         + allList.accountName +'","' 
                         + allList.accountPhone +'","' 
                         + allList.accountType +'","' 
                         + allList.accountRating +'","'
                         + allList.status +'","'
                         + allList.errorMessage + '"\n';

        }
        
        String content = csvHeader + csvBody ;
        
        Messaging.SingleEmailMessage mail = New Messaging.SingleEmailMessage();
        mail.setToAddresses(New List<String>{'sanjitlokare2192@gmial.com','sanjitlokare143@gmail.com'});
        mail.setSubject('Batch Process Complete: Account Deletion Report');
        
        mail.setPlainTextBody('The Account cleanup batch has finished.\n\n'+'Total Processed:' +wrapperList.size() + '\n' + 'Successful:'+ successCount+ '\n'+'Failed: ' + failedCount + '\n\n' + 
                             'Please see the attached CSV for full details.');
        
        Messaging.EmailFileAttachment csvAttach = New Messaging.EmailFileAttachment();
        Blob csvBlob = Blob.ValueOf(content);
        csvAttach.setFileName('Account_Deletion_Results.csv');
        csvAttach.setBody(csvBlob);
        csvAttach.setContentType('text/csv');
        
        mail.setFileAttachments(new Messaging.EmailFileAttachment[]{csvAttach});
        
        
        Messaging.SendEmailResult[] result1 = Messaging.SendEmail(New Messaging.SingleEmailMessage[]{mail});
        
        if(result1[0].isSuccess())
        {
            System.Debug('Email Sent Successfully');
        }
        else
        {
            System.Debug('Email not Sent Successfully due to '+ result1[0].getErrors()[0].getMessage());
        }     
    }
}