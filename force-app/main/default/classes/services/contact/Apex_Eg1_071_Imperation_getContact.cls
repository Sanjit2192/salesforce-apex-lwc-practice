public with sharing class Apex_Eg1_071_Imperation_getContact {

    @AuraEnabled
    public static list<Contact> getContact(String searchTXT)
    {
       String st = '%'+searchTXT+'%';

       List<Contact> allCont = [Select Id,FirstName,LastName,Phone,Email,Fax from Contact where Name LIKE :st];
       
       return allCont;

    }
}