public with sharing class apex_1411_getContacts_imperation 
{
    @AuraEnabled
    public static List<Contact> getRecords(String searchtxt)
    {
        if(String.isBlank(searchtxt))
        {
            return [SELECT Id, FirstName, LastName, Phone, Email,
                       Fax, MailingCity, MailingCountry, Description
                FROM Contact];
        }

        String st= '%'+ searchtxt + '%';
        
        List<Contact> allCon = [Select Id, FirstName, LastName, fax, Phone, MailingCity, MailingCountry, Description from Contact where Name LIKE :st];
        Return allCon;
        
    }
    
}