public with sharing class apex_1412_eg1_getAccount_wire {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(string searchtxt)
    {
        String st ='%' + searchtxt + '%';
        List<Account> AL = [Select Id,Name,Phone,Fax,Industry,Rating,Description From Account where Name LIKE :st];
        Return AL;
        
        
    }
}