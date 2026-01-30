trigger Trigger_2801_Child_Parent_Contact on Contact (before insert, after insert, after update) 
{
//Requirement: When a Contact is created or updated with a Level__c of 'Primary',
    // update the parent Account's custom field Primary_Contact_Email__c with that contact's email address.
    
    if(trigger.isAfter && trigger.isInsert || trigger.isAfter && trigger.isUpdate)
    {
        Apex_2801_Child_Parent_Contact.updateParentAccountEmail(trigger.new, trigger.oldMap);
    }
}