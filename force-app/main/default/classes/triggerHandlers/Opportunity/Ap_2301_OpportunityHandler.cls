public class Ap_2301_OpportunityHandler
{
    // create a follow up task whenever opportunity stage changed to closed won...
    
    Public Static Void createFollowUpTask(Map<Id, Opportunity>newMap, Map<Id, Opportunity>oldMap)
    {
        List<Task> tasksToCreate = new List<Task>();
        
        for(Opportunity newOp : newMap.values())
        {
            if(newOp.StageName == 'Closed Won' && oldMap.get(newOp.id).StageName != 'Closed Won')
            {
                Task T = New Task();
                T.Subject = 'Send a Welcome Package';
                T.Priority = 'High';
                T.Status = 'Not Started';
                
                T.WhatId = newOp.AccountId;
                T.OwnerId = newOp.OwnerId;
                
                tasksToCreate.add(T);
            }
        }
        
        if(!tasksToCreate.isEmpty())
        {
            Database.insert(tasksToCreate, false);
        }
    }
    
    
    //  update Latest Amount field with the opportunity amount
    
    Public Static Void updateLatestOppAmount(List<Opportunity> newList)
    {
        Map<Id, Account> accountToUpdate = new Map<Id, Account>();
        
        for(Opportunity O :newList)
        {
            if(O.Amount != null && O.AccountId != null)
            {
                Account Acc = new Account(Id = O.AccountId, Latest_Opp_Amount__c = O.Amount);
                
                accountToUpdate.put(Acc.Id, Acc);
            }
        }
        
        if(!accountToUpdate.isEmpty())
        {
            Database.update(accountToUpdate.values(), false);
        }
    }

}