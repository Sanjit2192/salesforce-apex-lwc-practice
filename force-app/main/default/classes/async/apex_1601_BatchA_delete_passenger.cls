public class apex_1601_BatchA_delete_passenger Implements Database.Batchable<sObject>, Database.Stateful
{
    // created list of string to store data for CSV instead of Wrapper class 
    // beacusase its more memory in the heap apaex and throws 
    // LimitException: Apex heap size too large error
    
    private List<String> deleteCsvRows = New List<String>();
    private List<String> caseCsvRows = New List<String>();
    
    // UPDATED: Track totals "on the fly" to avoid looping again in the Finish method.
    private Integer totalDeleted = 0;
    private Integer deleteFailures = 0;
    private Integer totalCasesCreated = 0;
    private Integer caseFailures = 0;
    
    // Start Method
    
    Public Database.QueryLocator start(Database.BatchableContext bc)
    {
        // fetched the record 
        return Database.getQueryLocator([Select Id, Registration_Fee__c,Name__c, Mobile_Number__c,
                                        Passenger_Primary_Email__c from Passenger__c where Registration_Fee__c <= 1000 AND Case_Created__c=false]);
    }
    
    // execute method
    
    Public Void execute(Database.BatchableContext bc, List<Passenger__c>fetchedRecord)
    {
        List<Passenger__c> toDeleteRecord = New List<Passenger__c>();
        List<Case> toInsertCase = New List<Case>();
        
        // We use a Map to keep track of which Case belongs to which Passenger 
       // because Database.insert doesn't return the original record's data.
       
        Map<Integer, Id> indexToPassengerId = new Map<Integer, Id>();
        
        for(Passenger__c eachPassenger : fetchedRecord)
        {
            
            if(eachPassenger.Registration_Fee__c <=100)
            {
                toDeleteRecord.add(eachPassenger);
            }
            else
            {
                indexToPassengerId.put(toInsertCase.size(),  eachPassenger.Id);
                
                toInsertCase.add(new Case( Subject = 'Follow up: Low Registration Fee for ' + eachPassenger.Name__c,
                                           Status = 'New',
                                           Origin = 'Web',
                                           Priority = 'High',
                                           Passenger__c = eachPassenger.Id));
            } 
        }
        
        // do DML on Passenger - delete record
        
       if(!toDeleteRecord.isEmpty())
       {
           Database.DeleteResult[] results = Database.delete(toDeleteRecord, false);
           
          for(integer i =0; i < results.size(); i++)
          {
              Passenger__c P = toDeleteRecord[i];
              Boolean isSuccess = results[i].isSuccess();  // store the result value success or failed
              
              if(isSuccess){totalDeleted++; }
              else{deleteFailures++; }
              
              String ErrorMsg = isSuccess ? 'N/A' : results[i].getErrors()[0].getMessage().escapeCsv();
              String row = '"' + P.Id + '","'+ P.Name__c + '","' + P.Mobile_Number__c +'","' + P.Passenger_Primary_Email__c + '","' 
                               + P.Registration_Fee__c + '","' + (isSuccess? 'Success' : 'Failed') + '","'
                               + ErrorMsg + '"';
              
              deleteCsvRows.Add(row);
          }
       }
        
        // do DML on Case - Insert record
        
        if(!toInsertCase.isEmpty())
        {
            Database.SaveResult[] results = Database.insert(toInsertCase, false);
            List<Passenger__c> passengersToUpdate = new List<Passenger__c>(); // change case Created Field
            
            for(integer i = 0; i < results.size(); i++)
            {
                Case C = toInsertCase[i];
                Id relatedPassengerId = indexToPassengerId.get(i); // Get the ID we stored earlier
                Boolean isSuccess = results[i].isSuccess();
                
                if(isSuccess)
                {
                    totalCasesCreated++; 
                    passengersToUpdate.add(new Passenger__c(
                                                             Id = relatedPassengerId,
                                                             Case_Created__c =true));
                }
                else
                {
                    caseFailures++;
                }
                
                String errorMsg = isSuccess ? 'N/A' : results[i].getErrors()[0].getMessage().escapeCsv();
                
                String row = '"' + (isSuccess ? String.valueOf(results[i].getId()) : 'N/A') + '","' + relatedPassengerId + '","'
                                 + C.Subject + '","' + C.Status + '","' + C.Origin + '","' + C.Priority + '","'
                                 + (isSuccess ? 'Successful' : 'Failed') +'","' + errorMsg + '"';
                
                caseCsvRows.add(row);
            }
            
            // update the case Created field
            
            Database.update(passengersToUpdate, false);
        }
    }
    
    Public Void finish(Database.BatchableContext bc)
    {
        // prepare for csv - delete passenger
        
        String deleteHeader ='Record Id,Name,Mobile Number,Email,Registration Fee,Status,Error\n';
        String csvDeleteContent =  deleteHeader + String.Join(deleteCsvRows, '\n');
        
        // prepare for csv - Case
        
        String insertCase ='Record Id,Passenger Id,Subject,Status,Origin,Priority,Success_Status,Error\n';
        String csvInsertCaseContent = insertCase + String.Join(caseCsvRows, '\n');
        
        // prepare for attachments - delete 
        
        Messaging.EmailFileAttachment csvDeleteAttach = new Messaging.EmailFileAttachment();
        csvDeleteAttach.setFileName('Deletions.csv');
        csvDeleteAttach.setBody(Blob.valueOf(csvDeleteContent));
        csvDeleteAttach.setContentType('text/csv');
        
         // prepare for attachments - Case 
         
        Messaging.EmailFileAttachment csvCaseAttach = new Messaging.EmailFileAttachment();
        csvCaseAttach.setFileName('Case Creation.csv');
        csvCaseAttach.setBody(Blob.valueOf(csvInsertCaseContent));
        csvCaseAttach.setContentType('text/csv');
        
        // Custom setting - DHI_Configuration__c dor email - not need to hardcode mail addrress..
        DHI_Configuration__c config = DHI_Configuration__c.getOrgDefaults();
        String reciepientEmail = (config.Admin_Email__c != null) ? config.Admin_Email__c : UserInfo.getUserEmail();
        
        // body
        
        String emailBody = 'The Passenger Processing job has completed.\n\n' +
                           'Summary:\n' +
                           '- Deleted: ' + totalDeleted + ' (Failures: ' + deleteFailures + ')\n' +
                           '- Cases Created: ' + totalCasesCreated + ' (Failures: ' + caseFailures + ')\n\n' +
                           'See attachments for details.';
        
        // prepare for mail
        
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(New List<String>{reciepientEmail});
        mail.setSubject('Passenger Batch Results - ' + Date.today().format());
        mail.setPlainTextBody(emailBody);
        
        mail.setFileAttachments(new Messaging.EmailFileAttachment[]{csvDeleteAttach,csvCaseAttach});
        
        // send mail
        
        Messaging.SendEmail(new Messaging.SingleEmailMessage[]{mail}); 
    }

}