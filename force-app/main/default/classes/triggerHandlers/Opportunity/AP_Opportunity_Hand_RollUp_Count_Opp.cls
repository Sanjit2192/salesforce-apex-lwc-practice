public class AP_Opportunity_Hand_RollUp_Count_Opp 
{
// Maintain Account.Total_Opportunities__c = Count of Active Opportunities related to that Account-
// Trigger should work on Opportunity:Insert,Update,Delete,Undelete

    Public Static Void updateAccountOpportunityCount(List<Opportunity>newList, List<Opportunity>oldList)
    {
        Set<Id> accountsIds = New Set<Id>();
        
        if(trigger.isInsert || trigger.isUpdate || trigger.isUndelete)
        {
                for(Opportunity O :newList)
                {
                    if(O.AccountId != Null)
                    {
                        accountsIds.add(O.AccountId);
                    }
                }
        }
        
        if(trigger.isUpdate || trigger.isDelete)
        {
            for(Opportunity O : oldList)
            {
                if(O.AccountId != null)
                {
                    accountsIds.add(O.AccountId);
                }
            }
        }
        
       if (accountsIds.isEmpty()) return;
        
        
        // aggreagate query
        
        Map<Id, Integer> accToOppCount = new Map<Id, Integer>();
        
        for(AggregateResult ar : [Select AccountId accId, Count(Id) countt From Opportunity where AccountId IN : accountsIds AND IsClosed = false Group By AccountId])
        {
            accToOppCount.put((Id) ar.get('accId'), (Integer) ar.get('countt'));
        }
        
        // Update accounts
        
        List<Account> accountsToUpdate = new List<Account>();
        
        for(Id accId : accountsIds)
        {
            Integer totalOppoCount = accToOppCount.containsKey(accId) ? accToOppCount.get(accId) : 0;
            
            accountsToUpdate.add(new Account(Id = accId, Total_Opportunities__c = totalOppoCount));
        }
        
        if(!accountsToUpdate.isEmpty())
        {
            Database.update(accountsToUpdate, false);
        }
    }
}