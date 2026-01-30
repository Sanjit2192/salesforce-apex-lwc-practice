trigger Tr_2301_OpportunityHandler on Opportunity (before insert,  after insert, after update, after delete,  after undelete) 
{
    // if stage is closed won create task
    
    if(trigger.isAfter && trigger.isUpdate)
    {
        Ap_2301_OpportunityHandler.createFollowUpTask(trigger.newMap, trigger.oldMap);
    }
    
    //  update Latest Amount field with the opportunity amount
     
    if(trigger.isAfter && trigger.isInsert)
    {
        Ap_2301_OpportunityHandler.updateLatestOppAmount(trigger.new);
    }
    
    // Maintain Account.Total_Opportunities__c = Count of Active Opportunities related to that Account-
    // Trigger should work on Opportunity:Insert,Update,Delete,Undelete
    
    if(Trigger.isAfter && (Trigger.isInsert || trigger.isUpdate || trigger.isDelete || trigger.isUndelete))
    {
        AP_Opportunity_Hand_RollUp_Count_Opp.updateAccountOpportunityCount(trigger.new, trigger.old);
    }
    
}