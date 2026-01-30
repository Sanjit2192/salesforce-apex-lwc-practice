public with sharing class CL_Account_Fetch_Wire
{
    @AuraEnabled(cacheable=true)
        public static List<Account> GetAccount()
        {
          
          List<Account> AC = [select Id, Name, phone, Rating, Industry from Account];
          return AC;
        }
    
}