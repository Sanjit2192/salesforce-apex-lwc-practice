public class A_2001_afterTrigger_accou_createCase 
{
    public static void account_Trigger_Handler(List<Account> newList, Map<Id,Account> oldMap)
    {
        List<Case> caseToInsert = New List<Case>();
        List<Id> accountIds = new List<Id>();
       
        for(Account A : newList)
        {
            Account oldAccount = oldMap.get(A.Id);
            
            if(oldAccount.Phone != null && A.Phone == null)
            {
                accountIds.add(A.Id);
                
                
               /* case newCase = new Case();
                newCase.Subject= 'Account phone number removed';
                newCase.AccountId = A.Id;
                newCase.Description = 'Case Created becauase account field phone number is changed to null';
                newCase.Status = 'New';
                newCase.Origin = 'System';
                
                caseToInsert.add(newCase); */
            }
        }
        
        if(!caseToInsert.isEmpty())
        {
            Database.insert(caseToInsert, false);
        }
        
        
    }
}