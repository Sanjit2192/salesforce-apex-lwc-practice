public class Apex_AccountTriggerHandler 
{
    Public Static Void preventDeleteWithActiveOpps(List<Account>oldList)
    {
        Set<Id> accountIds = new Set<Id>();
        
        for(Account Acc : oldList)
        {
            accountIds.add(Acc.Id);
        }
        
        if(accountIds.isEmpty()) return;
        
        // fetch the opportunities who is active
        
        set<Id> accIdsWithOpp = new Set<Id>();
        
        for(AggregateResult ar : [Select AccountId accId from Opportunity where AccountId IN : accountIds AND isClosed = false group by accountId])
        {
            accIdsWithOpp.add((id) ar.get('accId'));
        }
        
        for(Account Acc : oldList)
        {
            if(accIdsWithOpp.contains(Acc.Id))
            {
                acc.addError('This Account cannot be deleted because it has active Opportunities.');
            }
        }
    }

}