public class AccountWonAmountBatch 
implements Database.Batchable<SObject>, Database.Stateful
{
    public Decimal totalGrandValue = 0; 
    public List<String> csvRows = New List<String>();
    
    // START
    public List<Account> start(Database.BatchableContext bc)
    {
        return [SELECT Id,Name, Description, Rating, Industry, (SELECT Amount FROM Opportunities WHERE StageName = 'Closed Won')  FROM Account];
    }
    
    // EXECUTE
    public void execute(Database.BatchableContext bc, List<Account> btch)
    {
        if(csvRows.isEmpty())
        {
            csvRows.add('Account Name,Rating,Description,Industry,Won Amount');
        }
        
        List<Account> accountsToUpdate = new List<Account>();
        
        for (Account acc : btch)
        {
            Decimal wonAmount = 0;
            
            for (Opportunity opp : acc.Opportunities)
            {
                if (opp.Amount != null)
                {
                    wonAmount += opp.Amount;
                }
            }
            
            // Default Rating
            if (acc.Rating == null)
            {
                acc.Rating = 'Cold';
            }
            if(acc.Industry == null)
            {
                acc.Industry = 'Manufacturing';
            }
            
            // Description logic
            if (wonAmount == 0)
            {
                acc.Description = 'Zero opportunities related to this Account';
            }
            else
            {
                acc.Description = String.valueOf(wonAmount);
            }
            
            accountsToUpdate.add(acc);
            
            csvRows.add( '"' + acc.Name + '",' +
                         '"' + acc.Rating + '",' +
                         '"' + acc.Description + '",' +
                         '"' + acc.Industry + '",' +
                                wonAmount                );

            
            // CORRECT accumulation
            totalGrandValue += wonAmount;
        }
        
        Database.update(accountsToUpdate, false);
    }
    
    // FINISH
    public void finish(Database.BatchableContext bc)
    {        
        // prepre csv file
        
        String Contentt = String.Join(csvRows, '\n');
        
        Messaging.EmailFileAttachment csvAttach = New Messaging.EmailFileAttachment();
        csvAttach.setFileName('Account_Won_Report.csv');
        csvAttach.setBody(Blob.valueOf(Contentt));
        csvAttach.setContentType('text/csv');
        
        
        Messaging.SingleEmailMessage mail = New Messaging.SingleEmailMessage();
        
        mail.setToAddresses(New List<String>{'sanjitlokare143@gmail.com','sanjitlokare0356@gmail.com'});
                            
        mail.setSubject('Account Won Amount Report');
        
        mail.setPlainTextBody(
            'Please find attached the Account Won Amount CSV report.\n\n' +
            'Grand Total Won Amount: ' + totalGrandValue
        );
        
        mail.setFileAttachments(New List<Messaging.EmailFileAttachment>{csvAttach});
        
        Messaging.SendEmail(new List<Messaging.SingleEmailMessage>{mail});
        
        system.debug('mail has send successfully..');
                        
               
        
    }
}