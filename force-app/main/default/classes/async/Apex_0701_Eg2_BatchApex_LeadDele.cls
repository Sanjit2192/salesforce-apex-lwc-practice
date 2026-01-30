public class Apex_0701_Eg2_BatchApex_LeadDele Implements Database.Batchable<sobject>, Database.Stateful
{
    // wrapeer class to store porccessed data 
    
    Public class leadRecordFields
    {
        Public String FirstName;
        Public String LastName;
        Public String Company;
        Public String Title;
        Public String Phone;
        Public String recordId;
        
        Public String status;
        Public String ErrorMsg;  
    }
    
    public list<leadRecordFields> ProccessedallLeads = new list<leadRecordFields>();
    
    // start MEthod
    Public Database.QueryLocator start(Database.BatchableContext bc)
    {
        Return Database.getQueryLocator ([select Id, FirstName, LastName, Company, Title, Phone From Lead Where FirstName LIKE 'Vikrant%']);
    }
    
    // execute method
    Public Void execute(Database.BatchableContext bc, List<Lead> fetchedLeads)
    {
        Database.DeleteResult[] result = Database.Delete(fetchedLeads, false);
        
        if(!result.isEmpty())
        {
            for(Integer i =0; i < result.size(); i++)
            {
                leadRecordFields allLeads = new leadRecordFields();   // wrapper object to put data into wrapper class fields 
                
                allLeads.recordId = fetchedLeads[i].Id;
                allLeads.FirstName = fetchedLeads[i].FirstName;
                allLeads.LastName = fetchedLeads[i].LastName;
                allLeads.Company = fetchedLeads[i].Company;
                allLeads.Title = fetchedLeads[i].Title;
                allLeads.Phone = fetchedLeads[i].Phone;
                
                
                if(result[i].isSuccess())
                {
                    allLeads.status ='Success';
                    allLeads.ErrorMsg = 'N/A';
                }
                
                else
                {
                    allLeads.status ='Failed';
                    List<String> errors = New List<String>();
                    
                    for(Database.error err : result[i].getErrors())
                    {
                       errors.Add(err.getMessage());
                    }
                    
                 allLeads.ErrorMsg = String.Join(errors, ', ');   
                }
                
                ProccessedallLeads.Add(allLeads); 
            }
        }
    }
    
    Public Void finish(Database.BatchableContext bc)
    {
        // prepare csv files
        
        String csvHeader ='First Name,Last Name,Company,Title,Phone,RecordId,Status,Error Message\n';
        
        String csvBody ='';
        
        Integer Successful = 0;
        Integer Failed = 0;
        
        
        for(leadRecordFields csvData : ProccessedallLeads)
        {
            if(csvData.status == 'Success')
            {
                Successful++;
            }
            else
            {
               Failed++; 
            }
            
            // Using string escape and proper line breaks
            
            csvBody +='"' + (csvData.FirstName == null ? '' : csvData.FirstName) + '","'
                         + (csvData.LastName == null ? '' : csvData.LastName) + '","'
                         + (csvData.Company == null ? '' : csvData.Company) + '","'
                         + (csvData.Title == null ? '' : csvData.Title) + '","'
                         + (csvData.Phone == null ? '' : csvData.Phone) + '","'
                         + csvData.recordId + '","'
                         + csvData.status + '","'
                         + csvData.ErrorMsg + '"\n';
        }
        
        // prepare email
        
        Messaging.SingleEmailMessage mail = New Messaging.SingleEmailMessage();
        
        List<String> Addresses = New List<String>{'sanjitlokare143@gmail.com','sanjitlokare2192@gmail.com'};
            
        mail.setToAddresses(Addresses);
        mail.setSubject('Batch Apex Process: Lead Deletion with Certain Criteria is Completed.');
        mail.setHtmlBody('<b>Leads Releated to Given Criteria is Succesfully deleted.</b> <p></p>' + 
                         '<b>Total Succesful : </b>'+ Successful + '<p></p>' + 
                         '<b>Total Failed : </b>'+ Failed + '<p></p>' +  '<b>Please Find the Attached CSV File For your Reference.</b>' + '<p></p>' + 
                         '<b>Regards</b> <p></p>' + '<b>Sanjit Lokare</b>' );
        
        
        // prepare csv --- create object ans initialize
        
        Messaging.EmailFileAttachment csvAttach = New Messaging.EmailFileAttachment();
        
        
        csvAttach.setFileName('Deleted Lead.csv');
        csvAttach.setBody(Blob.valueOf(csvHeader + csvBody));
        csvAttach.setContentType('text/csv');
        
        mail.setFileAttachments(New Messaging.EmailFileAttachment[]{csvAttach});
        
        // send email
        
        Messaging.SendEmailResult[] result =  Messaging.SendEmail(New Messaging.SingleEmailMessage[]{mail});
        
        if(result[0].isSuccess())
        {
            System.Debug(' Mail Sent Succesfully....');
        }
        else
        {
            System.Debug('Mail Not Sent Sucessfully due to : ' + result[0].getErrors());
        }
        
    }
}