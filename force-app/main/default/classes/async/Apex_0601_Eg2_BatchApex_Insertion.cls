public class Apex_0601_Eg2_BatchApex_Insertion Implements Database.Batchable<Integer>, Database.Stateful
{
    // lead insertion
    
    Public Class wrapperClass
    {
        Public String FirstName;
        Public String LastName;
        Public String Company;
        Public String Title;
        Public String Phone;
        
        
        Public String status;
        Public String recordId;
        Public String ErrorMsg;
    }
    
    Public List<wrapperClass> leadLog = new List<wrapperClass>();
    
    private Integer totalRecordsToCreate;
    
    Public Apex_0601_Eg2_BatchApex_Insertion(Integer Count)
    {
        this.totalRecordsToCreate = count;
    }
    
    Public Iterable<Integer> start(Database.BatchableContext bc)
    {
        List<Integer> iterations = new List<Integer>();
        for(integer i = 0; i < totalRecordsToCreate; i++)
        {
            iterations.Add(i);
        }
        return iterations;
    }
    
    public void execute(Database.BatchableContext bc, List<Integer> totalCount)
    {
        List<Lead>  allLeads = new List<Lead>();
        
        for(Integer i : totalCount)
        {
            Lead L = New Lead();
            
            L.FirstName ='Vikrant';
            L.LastName ='Patil';
            L.Company ='Cognizant';
            L.Title ='Associate Engineer';
            L.Phone ='932253567'+i;
            L.Status ='Open - Not Contacted';
            
            allLeads.add(L);
        }
        
        If(!allLeads.isEmpty())
        {
            Database.saveResult[] result = Database.insert(allLeads, false);
            
            for(integer i =0; i< result.size(); i++)
            {
                wrapperClass wrapper = new wrapperClass();
                
                Lead originalLead = allLeads[i];
                
                wrapper.FirstName = originalLead.FirstName;
                wrapper.LastName = originalLead.LastName;
                wrapper.Company = originalLead.Company;
                wrapper.Title = originalLead.Title;
                wrapper.Phone = originalLead.Phone;
                
                
                if(result[i].isSuccess())
                {
                    wrapper.recordId = result[i].getId();
                    wrapper.status = 'Success';
                    wrapper.ErrorMsg ='N/A';
                }
                else
                {
                    wrapper.status = 'Failed';
                    wrapper.ErrorMsg = result[i].getErrors()[0].getMessage();
                }
                
                leadLog.add(wrapper);
                
            }
        }
    }
    
    public void finish(Database.BatchableContext bc) {
        if (leadLog.isEmpty()) return;

        // Build CSV using a List for better memory performance than += string concatenation
        List<String> csvRows = new List<String>();
        csvRows.add('First Name,Last Name,Company,Status,Record ID,Error Message');

        for (wrapperClass log : leadLog) {
            String row = String.format('"{0}","{1}","{2}","{3}","{4}","{5}"', new List<Object>{
                log.firstName,
                log.lastName,
                log.company,
                log.status,
                log.recordId != null ? String.valueOf(log.recordId) : '',
                log.ErrorMsg != null ? log.ErrorMsg.escapeJava() : ''
            });
            csvRows.add(row);
        }

        sendEmail(String.join(csvRows, '\n'));
    }

    private void sendEmail(String csvContent) {
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        
        // In industry, use Custom Labels or a dynamic query for recipients
        String[] toAddresses = new String[] {'sanjitlokare143@gmail.com'}; 
        
        mail.setToAddresses(toAddresses);
        mail.setSubject('Batch Process Complete: Lead Insertion Report');
        mail.setHtmlBody('Please find the attached CSV for the results of the Lead insertion batch.');

        Messaging.EmailFileAttachment attachment = new Messaging.EmailFileAttachment();
        attachment.setFileName('Lead_Insert_Report.csv');
        attachment.setBody(Blob.valueOf(csvContent));
        attachment.setContentType('text/csv');

        mail.setFileAttachments(new Messaging.EmailFileAttachment[] { attachment });
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
    }
}