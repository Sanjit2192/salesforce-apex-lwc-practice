public class Apex_0901_Eg1_BatchA_UpdateDHI Implements Database.Batchable<sObject>, Database.Stateful
{
    public class wrapperClass
    {
        Public string recordId;
        Public string FirstName;
        Public string LastName;
        Public string Email;
        Public string Phone;
        Public string MobilePhone;
        Public string Status;
        Public string errorMsg;
    }
    
    Public List<wrapperClass> allAddedDetails = new List<wrapperClass>();
    
    Public Database.QueryLocator start(Database.BatchableContext bc)
    {
        return Database.getQueryLocator ([select Id,Passenger_First_Name__c, Passenger_Last_Name__c,
                                          Passenger_Primary_Email__c, Passenger_Phone__c , 
                                          Mobile_Number__c, DHI__c from Passenger__c WHERE DHI__c = null]);
    }
    
    Public Void execute(Database.BatchableContext bc, List<Passenger__c> allPassengers)
    {
        // Fetch weights from Custom Setting (Industry Best Practice)
        
        DHI_Configuration__c config = DHI_Configuration__c.getOrgDefaults();
        
        // default 33.33 if the setting is not pupulated to avoid nullPointerException
        
        Decimal eWeight = (config.Email_Weight__c != null)? config.Email_Weight__c :33.33;
        Decimal pWeight = (config.Phone_Weight__c != null) ? config.Phone_Weight__c : 33.33;
        Decimal mWeight = (config.Mobile_Weight__c != null) ? config.Mobile_Weight__c :33.34;
        
        
        List<Passenger__c> updatedList = new List<Passenger__c>();
        
       
        for(Passenger__c passenger : allPassengers)
        {
            /* Integer count = 0;
            
            if(passenger.Passenger_Primary_Email__c != null){  count++;  }
            if(passenger.Passenger_Phone__c != null){  count++;  }
            if(passenger.Mobile_Number__c != null){  count++;   }
            
             Decimal value=0;
            
            if(count == 3) {
                value = 100;
            } 
            else if(count == 2) {
                value = 66.33;
            } 
            else if(count == 1) {
                value = 33.33;
            } 
            else {
                value = 0;
            } */
            
            Decimal dhiTotal =0;
            
            if(String.isNotBlank(passenger.Passenger_Primary_Email__c)) { dhiTotal += eWeight;  }
            if(String.isNotBlank(passenger.Passenger_Phone__c)){  dhiTotal  += pWeight;  }
            if(passenger.Mobile_Number__c != null){  dhiTotal  += mWeight;   }
            
            // update the DHI field
            
                passenger.DHI__c = dhiTotal;
                updatedList.add(passenger); 

        }
        
        Database.SaveResult[] result = Database.update(updatedList, false);
        
        for(Integer i = 0; i< result.size(); i++)
        {
            wrapperClass wrapper = new wrapperClass();
            
            Passenger__c P = updatedList[i];
            
            wrapper.FirstName = P.Passenger_First_Name__c;
            wrapper.LastName = P.Passenger_Last_Name__c;
            wrapper.Email = (p.Passenger_Primary_Email__c == null) ? 'N/A' : p.Passenger_Primary_Email__c;
            wrapper.Phone = (p.Passenger_Phone__c == null) ? 'N/A' : p.Passenger_Phone__c;
            wrapper.MobilePhone = (p.Mobile_Number__c == null) ? 'N/A' : String.valueOf(P.Mobile_Number__c);
            
            
            if(result[i].isSuccess())
            {
                wrapper.recordId = result[i].getId();
                wrapper.Status = 'Updated Succesffuly';
                wrapper.errorMsg = 'N/A';
            }
            else
            {
                wrapper.recordId = result[i].getId();
                wrapper.Status = 'Failed';
                wrapper.errorMsg = result[i].getErrors()[0].getMessage();
            }
            
            allAddedDetails.Add(wrapper);
        }
    }
    
    Public void finish(Database.BatchableContext bc)
    {
         DHI_Configuration__c config = DHI_Configuration__c.getOrgDefaults();
        String recipientEmail = (config.Admin_Email__c != null) ? config.Admin_Email__c : UserInfo.getUserEmail();
        // prepare csv
        
        List<String> csvRows = new List<String>();
        
        csvRows.add('Record Id,First Name,Last Name,Email,Phone,Mobile Number,Status,Error Message');
        
        for(wrapperClass log : allAddedDetails)
        {
            
            String rows = String.format('"{0}","{1}","{2}","{3}","{4}","{5}","{6}","{7}"', new List<Object>{
            log.recordId,
            log.FirstName,
            log.LastName,
            log.Email,
            log.Phone,
            log.MobilePhone,
            log.Status,
            log.errorMsg});
            
            csvRows.add(rows);
        }
        
        String content = string.Join(csvRows,'\n');
        
        
        // send email
        
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(New List<String>{recipientEmail,'sanjitlokare2192@gmail.com'});
        mail.setSubject('Updating DHI Field Is Succesfullt Completed..');
        
        mail.setHtmlBody('<p>Hello Team,</p>' +
                         '<p>The <b>DHI Batch Job</b> has completed successfully.</p>' +
                         '<p>Please find the attached CSV file containing update status details.</p>' +
                         '<br/><p>Regards,<br/>Salesforce System</p>');
        
        Messaging.EmailFileAttachment csvAttach = new Messaging.EmailFileAttachment();
        csvAttach.setFileName('DHI-Updated File.csv');
        csvAttach.setBody(Blob.valueOf(content));
        csvAttach.setContentType('text/csv');
        
        mail.setFileAttachments(New Messaging.EmailFileAttachment[]{csvAttach});
        
        // send email
        
        Messaging.SendEmail(New Messaging.SingleEmailMessage[]{mail});        
    }
}