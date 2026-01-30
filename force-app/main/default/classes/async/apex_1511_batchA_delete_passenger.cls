public class apex_1511_batchA_delete_passenger Implements Database.Batchable<sObject>, Database.Stateful
{
    public class wrapperClass
    {
        Public String Name;
        Public String MobileNumber;
        Public String Email;
        Public String registrationFee;
        
        Public String Status;
        Public String errorMsg;
        
        Public Id recordId;
    }
    
    public class wrapperClass2
    {
        Public String Subject;
        Public String Origin;
        Public String Status2;
        Public String Priority;
        
        Public String Status_Case;
        Public String errorMsg_Case;
        
        Public Id recordId_Case;
    }
    
    Public List<wrapperClass> allDeleteData = new List<wrapperClass>();
    Public List<wrapperClass2> allCreateData = new List<wrapperClass2>();
    
    
    Public Database.QueryLocator start(Database.BatchableContext bc)
    {
        return Database.getQueryLocator ([Select Id, Registration_Fee__c,Name__c, Mobile_Number__c,
                                          Passenger_Primary_Email__c from Passenger__c where Registration_Fee__c <= 1000]);
    }
    
    
    Public Void execute(Database.BatchableContext bc, List<Passenger__c> fetchedRecord)
    {
        List<Passenger__c> passengersToDelete = new List<Passenger__c>();
        
        List<Case> toCreateCase = New List<Case>();
        
        for(Passenger__c eachPassenger : fetchedRecord)
        {
            if(eachPassenger.Registration_Fee__c <= 100)
            {
                passengersToDelete.add(eachPassenger);
            }
            else if(eachPassenger.Registration_Fee__c >=101 && eachPassenger.Registration_Fee__c <= 1000)
            {
                toCreateCase.add(New Case(
                                           Subject = 'Follow up: Low Registration Fee for ' + eachPassenger.Name__c,
                                           Status = 'New',
                                           Origin = 'Web',
                                           Priority = 'High'));
            }
         }  
        
            
            if(!passengersToDelete.isEmpty())
            {
                Database.DeleteResult[] DeleteResult = Database.Delete(passengersToDelete, false);
                
                for(integer i=0; i < DeleteResult.size(); i++)
                {
                    wrapperClass wrapper = new wrapperClass();
                    
                    Passenger__c p = passengersToDelete[i];
                    
                    wrapper.Name = P.Name__c;
                    wrapper.MobileNumber = String.valueOf(P.Mobile_Number__c);
                    wrapper.Email = P.Passenger_Primary_Email__c;
                    wrapper.registrationFee = String.valueOf(P.Registration_Fee__c);
                    
                    if(DeleteResult[i].isSuccess())
                    {
                        wrapper.recordId = DeleteResult[i].getId();
                        wrapper.Status = 'Successful';
                        wrapper.errorMsg = 'N/A';
                    }
                    else
                    {
                        wrapper.recordId = passengersToDelete[i].Id;
                        wrapper.Status = 'Failed';
                        wrapper.errorMsg =DeleteResult[i].getErrors()[0].getMessage();
                    }
                    
                    allDeleteData.add(wrapper);
                }
            }
            
            if(!toCreateCase.isEmpty())
            {
                Database.SaveResult[] CreateCaseResult = Database.insert(toCreateCase, false);
                
                for(integer i = 0; i < CreateCaseResult.size(); i++)
                {
                    wrapperClass2 wrapper = new wrapperClass2();
                    
                    Case C = toCreateCase[i];
                    
                    wrapper.Subject = C.Subject;
                    wrapper.Status2 = C.Status;
                    wrapper.Origin = C.Origin;
                    wrapper.Priority = C.Priority;
                    
                    if(CreateCaseResult[i].isSuccess())
                    {
                        wrapper.recordId_Case = CreateCaseResult[i].getId();
                        wrapper.Status_Case = 'Successfully';
                        wrapper.errorMsg_Case = 'N/A';
                    }
                    else
                    {
                        wrapper.Status_Case = 'Failed';
                        wrapper.errorMsg_Case = CreateCaseResult[i].getErrors()[0].getMessage();
                    }
                    
                    allCreateData.add(wrapper);
                }
            }
        
    }
    
    Public Void finish(Database.BatchableContext bc)
    {
        
        Integer totalDeleted = 0;
        Integer deleteFailures = 0;
         
        for(wrapperClass w : allDeleteData) 
        {
          if(w.Status == 'Successful') totalDeleted++;
          else deleteFailures++;
         }

        Integer totalCases = 0;
        Integer caseFailures = 0;
        
        for(wrapperClass2 w : allCreateData)
        {
         if(w.Status_Case == 'Successfully') totalCases++;
         else caseFailures++;
        }
        
        // prepare csv for deletion
        
        String csvDeleteContent ='Record ID,Name,Mobile,Email,Fee,DML Status,Error\n';
        
        for(wrapperClass w : allDeleteData)
        {
            csvDeleteContent += '"' + w.recordId +'","' 
                                    + w.Name +'","' 
                                    + w.MobileNumber +'","' 
                                    + w.Email +'","' 
                                    + w.registrationFee +'","' 
                                    + w.Status +'","' 
                                    + w.errorMsg +'"\n' ;
        }
        
        // prepare csv for Insertion
        
        String csvInsertContent = 'Record Id,Subject,Status2,Origin,Priority,Success_Status,Error\n';
        
        for(wrapperClass2 i : allCreateData)
        {
            csvInsertContent += '"' + i.recordId_Case + '","'
                                    + i.Subject + '","'
                                    + i.Status2 + '","'
                                    + i.Origin + '","'
                                    + i.Priority + '","'
                                    + i.Status_Case + '","'
                                    + i.errorMsg_Case + '"\n';
        }
         
        DHI_Configuration__c config = DHI_Configuration__c.getOrgDefaults();
        
        String recipientMail = (config.Admin_Email__c != null) ? config.Admin_Email__c : UserInfo.getUserEmail();
        
        String emailBody = 'Hello Team,\n\n' +
                           'The automated Passenger Processing Batch job has completed successfully.\n\n' +
                           '--- EXECUTION SUMMARY ---\n' +  
                           'Total Passengers Processed: ' + (allDeleteData.size() + allCreateData.size()) + '\n\n' +
                           '1. PASSENGER DELETION (Fee < 100):\n' +
                           '   - Successfully Deleted: ' + totalDeleted + '\n' +
                           '   - Failed to Delete: ' + deleteFailures + '\n\n' +
                           '2. CASE CREATION (Fee 101 - 1000):\n' +
                           '   - Cases Created: ' + totalCases + '\n' +
                           '   - Failed to Create: ' + caseFailures + '\n' +
                           '--------------------------\n\n' +
                           'Please review the attached CSV files for a detailed line-by-line breakdown of record IDs and specific error messages.\n\n' +
                           'Regards,\n' +
                           'Salesforce Automation System';
        
        // prepare mail
        
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        
        
        Messaging.EmailFileAttachment deleteAtt = new Messaging.EmailFileAttachment();
        deleteAtt.setFileName('Deleted_Passengers.csv');
        deleteAtt.setBody(Blob.valueOf(csvDeleteContent));

        Messaging.EmailFileAttachment caseAtt = new Messaging.EmailFileAttachment();
        caseAtt.setFileName('Created_Cases.csv');
        caseAtt.setBody(Blob.valueOf(csvInsertContent));
        
        
        mail.setToAddresses(New List<String>{recipientMail, 'sanjitlokare2191@gmail.com'});
        mail.setSubject('Passenger Batch Processing Results');
        mail.setPlainTextBody(emailBody);
        
        
        mail.setFileAttachments(new Messaging.EmailFileAttachment[] {deleteAtt, caseAtt});
        
        
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] {mail});
        
    }

}