public class Apex_2601_Parent_Child_Account 
{
    // Parent-to-Child Example: Update Contact Phone when Account Phone changes
    
    Public Static void updateChildContactPhone(List<Account>newList, Map<Id,Account> oldMap)
    {
        // store account ids with changed field
        Map<Id, String> accountsWithChangedData = new Map<Id, String>();
        
        // get the account whose phone field is changed
        for(Account A : newList)
        {
            if(A.Phone != oldMap.get(A.Id).Phone)
            {
                accountsWithChangedData.put(A.Id, A.Phone);
            }
        }
        
        if(accountsWithChangedData.isEmpty()) return ;
        
        if(!accountsWithChangedData.isEmpty())
        {
            List<Contact> contactsToUpdate = [Select Id, AccountId From Contact where AccountId IN : accountsWithChangedData.keySet()];
            
            for(Contact C : contactsToUpdate)
            {
                C.Phone = accountsWithChangedData.get(C.AccountId);
            }
            
            if(!contactsToUpdate.isEmpty())
            {
                Database.update(contactsToUpdate, false);
            }
        }
    }
    
    // Scenario: When an Account's BillingAddress is updated, sync that address to the MailingAddress of all its related Contacts.
    
    Public Static Void  updateChildContactAddress(List<Account> newList, Map<Id,Account> oldMap)
    {
        //create map to store the changed data
        
        Map<Id,Account> accountsWithChangedData = new Map<Id, Account>();
        
        for(Account A : newList)
        {
            if(A.BillingCountry != oldMap.get(A.Id).BillingCountry || A.BillingStreet != oldMap.get(A.Id).BillingStreet ||
                A.BillingCity != oldMap.get(A.Id).BillingCity ||  A.BillingPostalCode != oldMap.get(A.Id).BillingPostalCode || 
                A.BillingState != oldMap.get(A.Id).BillingState)
            {
                accountsWithChangedData.put(A.Id, A);
            }
        }
        
        if(accountsWithChangedData.isEmpty()) return;
        
            List<Contact> contactsToUpdate  = [Select Id,AccountId From Contact Where AccountId IN : accountsWithChangedData.keySet()];
            
            for(Contact C : contactsToUpdate)
            {
                C.MailingCountry = accountsWithChangedData.get(C.AccountId).BillingCountry;
                C.MailingStreet = accountsWithChangedData.get(C.AccountId).BillingStreet;
                C.MailingCity = accountsWithChangedData.get(C.AccountId).BillingCity;
                C.MailingPostalCode = accountsWithChangedData.get(C.AccountId).BillingPostalCode;
                C.MailingState = accountsWithChangedData.get(C.AccountId).BillingState;
            }
            
            if(!contactsToUpdate.isEmpty())
            {
                Database.update(contactsToUpdate, False);
            }
    }
    
    // The Scenario: When an Account's Type is updated to 'Technology Partner', 
    // you need to update all related Opportunities to set their Description to: "Priority Partner Account - Evaluate for discount."
    
    Public Static Void updateChildOpportunityDesc(List<Account>newList, Map<Id, Account>oldMap)
    {
        Set<Id> accountsWithChangedData = new Set<Id>();
        
        for(Account A : newList)
        {
            if(A.Type == 'Technology Partner' && oldMap.get(A.Id).Type != 'Technology Partner')
            {
                accountsWithChangedData.add(A.Id);
            }
        }
        
        if(accountsWithChangedData.isEmpty()) return ;
        
        List<Opportunity>  opportunitiesToUpdate = [Select Id, AccountId from Opportunity where AccountId IN : accountsWithChangedData];
        
        for(Opportunity O : opportunitiesToUpdate)
        {
            O.Description = 'Priority Partner Account - Evaluate for discount.';
        }
        
        if(!opportunitiesToUpdate.isEmpty())
        {
            Database.update(opportunitiesToUpdate, false);
        }
    }

}