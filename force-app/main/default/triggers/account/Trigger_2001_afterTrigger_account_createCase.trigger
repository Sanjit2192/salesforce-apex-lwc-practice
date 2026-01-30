trigger Trigger_2001_afterTrigger_account_createCase on Account (after update) 
{
    
    if(trigger.isAfter && trigger.isUpdate)
    {
        A_2001_afterTrigger_accou_createCase.account_Trigger_Handler(trigger.new, trigger.oldMap);
    }
    

}