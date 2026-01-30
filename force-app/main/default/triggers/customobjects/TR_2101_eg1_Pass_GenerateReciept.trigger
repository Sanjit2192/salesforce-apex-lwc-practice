trigger TR_2101_eg1_Pass_GenerateReciept on Passenger__c (after insert,after update, before update, before insert) 
{
    if(trigger.isAfter && trigger.isInsert)
    {
       // Ap_2101_eg1_Pass_GenerateReciept.Pass_GenerateReciept(trigger.newMap);
        Ap_2101_eg1_Pass_GenerateReciept receiptJob = new Ap_2101_eg1_Pass_GenerateReciept(trigger.newMap);
        System.enqueueJob(receiptJob);
    }
    
    
    // check the email field is valid or not
    
    if(trigger.isBefore && trigger.isUpdate)
    {
        A_2201_eg1_Pass_ValidEmail.validateEmail(trigger.newMap, trigger.oldMap);
    }

}