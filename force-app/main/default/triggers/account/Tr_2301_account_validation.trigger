trigger Tr_2301_account_validation on Account (before insert, before update, after update, after delete, before delete) 
{
    // validate the Annual revenue of account
    
    if(trigger.isBefore && trigger.isInsert)
    {
        Ap_2301_account_validation.validateAccount(trigger.new);
    }
    
    // prevent from delete if industry is "banking"
    
    if( trigger.isBefore && trigger.isDelete)
    {
        Ap_2301_account_validation.validateIndustryAcc(trigger.old);
    }
    
     // Parent-to-Child Example: Update Contact Phone when Account Phone changes
     
    if(trigger.isAfter && trigger.isUpdate)
    {
        Apex_2601_Parent_Child_Account.updateChildContactPhone(trigger.new, trigger.oldMap);
    }
    
      // Parent-to-Child Example: Update Contact Address when Account Address changes
      
    if(trigger.isAfter && trigger.isUpdate)
    {
        Apex_2601_Parent_Child_Account.updateChildContactAddress(trigger.new, trigger.oldMap);
    }
    
    // The Scenario: When an Account's Type is updated to 'Technology Partner', 
    // you need to update all related Opportunities to set their Description to: "Priority Partner Account - Evaluate for discount."
    
    if(trigger.isAfter && trigger.isUpdate)
    {
        Apex_2601_Parent_Child_Account.updateChildOpportunityDesc(trigger.new, trigger.oldMap);
    }
    
    if(trigger.isBefore && trigger.isDelete)
    {
        Apex_AccountTriggerHandler.preventDeleteWithActiveOpps(trigger.old);
    }
    
    
    
}