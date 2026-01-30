public class Apex_0501_Eg2_BatchApex Implements Database.Batchable<sObject>
{
    Public List<Account> start(Database.BatchableContext bc)
    {
        return [select Id, Name From Account where Name LIKE 'ram%'];
    }
    
    Public Void execute(Database.BatchableContext bc ,List<Account> BTCH)
    {
        for(Account A : BTCH)
        {
            A.Name ='Accenture Technology';
        }
        
        Database.SaveResult[] result = Database.update(BTCH, false);
        
        for(Database.SaveResult res : result)
        {
            if(!res.isSuccess())
            {
                for(Database.error err : res.getErrors())
                {
                    System.Debug('Error on record ' + res.getId() + ': ' + err.getMessage());
                }
            }
        }
        
    }
    
    public void finish(Database.BatchableContext bc)
    {
        
        System.Debug('Batch Job Completed');
        
    }
  
}