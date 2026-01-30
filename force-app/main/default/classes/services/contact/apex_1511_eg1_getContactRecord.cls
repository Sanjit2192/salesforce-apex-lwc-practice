public with sharing class apex_1511_eg1_getContactRecord 
{
    @AuraEnabled(cacheable=true)
    public static list<Contact> getContactRecord(String text) 
    {
        String st = '%'+text+'%';

        return [SELECT Id, FirstName, LastName, Phone, Email, Department, Title, MailingCountry, MailingCity from Contact where Name LIKE: st];
    }
}