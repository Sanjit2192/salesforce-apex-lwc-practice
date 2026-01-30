public class Apex_2801_Child_Parent_Contact 
{
    //Requirement: When a Contact is created or updated with a Level__c of 'Primary',
    // update the parent Account's custom field Primary_Contact_Email__c with that contact's email address.
    
    Public Static void updateParentAccountEmail(list<Contact>newList, Map<Id, Contact>oldMap)
    {
        Map<Id, String> changedDataId = New map<Id, String>();
        
        for(Contact C : newList )
        {
            Contact oldCon = oldMap != null ? oldMap.get(C.id) : null;
            
            Boolean isChanged = oldCon == null || C.Level__c != oldCon.Level__c || c.Email != oldCon.Email;
            
            if(C.AccountId != Null && isChanged && C.Level__c == 'Primary')
            {
                changedDataId.put(C.AccountId, C.Email);
            }
        }
        
        if(changedDataId.isEmpty()) return;
        
        // Account updattion
        
        List<Account> accountsToUpdate = new List<Account>();
        
        for(Id accId : changedDataId.keySet())
        {
            accountsToUpdate.add(New Account(Id = accId, Primary_Contact_Email__c = changedDataId.get(accId)));
        }
        
        if(!accountsToUpdate.isEmpty())
        {
            Database.update(accountsToUpdate, false); 
        }
        
    }
    

}