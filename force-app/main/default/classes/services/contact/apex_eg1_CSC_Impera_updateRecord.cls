public with sharing class apex_eg1_CSC_Impera_updateRecord {

    @AuraEnabled(cacheable=true)
    public static list<Contact> getContacts(string searchTXT)
    {
        String text = '%'+ searchTXT + '%';

        
        List<Contact> allCon = [Select Id, FirstName, LastName, fax, Phone, MailingCity, MailingCountry from Contact where Name LIKE :text];
        Return allCon;
    }
}